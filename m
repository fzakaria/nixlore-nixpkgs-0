From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: default withLdns to false
Date: Thu, 08 Oct 2026 17:13:11 +0000
Message-ID: <571725.r5460320480@nixpkgs.nixlore.dev>
In-Reply-To: <571725@nixpkgs.nixlore.dev>
References: <571725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571725#pullrequestreview-5460320480
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I sent Claude on a research mission about these claims; following the links, the distros claim looks correct. Avoid your eyes if you don't like LLM reports, but it helped me say yes.

-----

Distro survey

| Distro | ldns? | Citation |
|---|---|---|
| Debian | No | [`debian/rules`](https://salsa.debian.org/ssh-team/openssh/-/blob/master/debian/rules#L53-111): `confflags` has no `--with-ldns` |
| Ubuntu | No | [`debian/rules` @ ubuntu/devel](https://git.launchpad.net/ubuntu/+source/openssh/tree/debian/rules?h=ubuntu/devel): no `ldns` anywhere |
| Fedora | No | [`openssh.spec` (rawhide)](https://src.fedoraproject.org/rpms/openssh/blob/rawhide/f/openssh.spec#_287): `%configure` has no ldns. The 2009 changelog entry "Added dnssec support" ([rhbz 205842](https://bugzilla.redhat.com/show_bug.cgi?id=205842)) is unrelated. |
| Arch | No (dropped Feb 2024) | [`78be9ea6` "Do not build against ldns"](https://gitlab.archlinux.org/archlinux/packaging/packages/openssh/-/commit/78be9ea60bcca662b8c27e0bc2f724dfeb3b4d78), closing [Arch openssh issue 2](https://gitlab.archlinux.org/archlinux/packaging/packages/openssh/-/issues/2) |
| Alpine | No | [`main/openssh/APKBUILD`](https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/main/openssh/APKBUILD) |
| Gentoo | Opt-in USE flag, off by default | [`openssh-9.9_p2-r4.ebuild`](https://gitweb.gentoo.org/repo/gentoo.git/tree/net-misc/openssh/openssh-9.9_p2-r4.ebuild#n29): `IUSE="… ldns …"` (not `+ldns`) |
| **Void** | **Yes, default on** | [`srcpkgs/openssh/template`](https://github.com/void-linux/void-packages/blob/master/srcpkgs/openssh/template#L40-L41): `build_options_default="fido2 gssapi ldns ssl"` |
| Homebrew (non-distro) | Yes | [`Formula/o/openssh.rb`](https://github.com/Homebrew/homebrew-core/blob/main/Formula/o/openssh.rb#L28): `depends_on "ldns"`, `--with-ldns` |
| FreeBSD base (non-Linux) | Yes | [`secure/ssh.mk`](https://github.com/freebsd/freebsd-src/blob/main/secure/ssh.mk#L21-L22): `MK_LDNS` → `-DHAVE_LDNS=1` |
| FreeBSD ports (non-Linux) | Yes | [`security/openssh-portable/Makefile`](https://github.com/freebsd/freebsd-ports/blob/main/security/openssh-portable/Makefile#L46): `LDNS` in `OPTIONS_DEFAULT` |

### Arch's rationale

From [`78be9ea6`](https://gitlab.archlinux.org/archlinux/packaging/packages/openssh/-/commit/78be9ea60bcca662b8c27e0bc2f724dfeb3b4d78):

> Since glibc 2.31 the trust-ad configuration option in /etc/resolv.conf
> is available and offers DNSSEC validation.
> This AD bit is unfortunately ignored by ldns.
> With glibc >= 2.31 there is no longer a reason to rely on ldns as DNS
> resolver.

In other words, ldns trusts the AD bit from any configured nameserver, which bypasses glibc's `trust-ad` guard.

## Technical claims

### "Requires non-standard /etc/resolv.conf options": true

ldns 1.9.2 `resolver.c` (from the nixpkgs `ldns.src` tarball), `ldns_resolver_new_frm_fp_l`:
```c
keyword[LDNS_RESOLV_ANCHOR] = "anchor";          /* line 802 */
...
case LDNS_RESOLV_ANCHOR:                         /* line 936 */
        /* a file containing a DNSSEC trust anchor */
```
`anchor <file>` is ldns-only syntax. NixOS has no first-class way to write it: [`nixos/modules/config/resolvconf.nix`](https://github.com/NixOS/nixpkgs/blob/0e0e7648c15bdfe55bd8eb11291b8cffd55c8cfa/nixos/modules/config/resolvconf.nix#L12-L16) only produces an `options` line.

### "Immediately fail because it has no root trust anchor": a bit overstated

OpenSSH [`openbsd-compat/getrrsetbyname-ldns.c`](https://github.com/openssh/openssh-portable/blob/master/openbsd-compat/getrrsetbyname-ldns.c#L150-L174):
```c
if (ldns_pkt_ad(pkt)) {
        rrset->rri_flags |= RRSET_VALIDATED;
} else { /* AD is not set, try autonomous validation */
        ...
        if ((err = ldns_verify_trusted(ldns_res, rrdata, rrsigs,
             trusted_keys)) == LDNS_STATUS_OK) {
```
If the upstream resolver sets AD (e.g. systemd-resolved with `DNSSEC=yes`, or a local unbound), the record is accepted as validated without any trust anchor. It only tries its own validation, the step that needs an anchor, when AD is absent. Even then the connection doesn't abort; the SSHFP match is just treated as unverified.

### The non-ldns path also needs resolver config

Without ldns, OpenSSH uses glibc `res_query`, which (glibc ≥ 2.31) only passes the AD bit through when `options trust-ad` is set. NixOS already does this when `useLocalResolver` is enabled ([`resolvconf.nix#L16`](https://github.com/NixOS/nixpkgs/blob/0e0e7648c15bdfe55bd8eb11291b8cffd55c8cfa/nixos/modules/config/resolvconf.nix#L16)):
```nix
++ lib.optional cfg.useLocalResolver "trust-ad";
```
So `VerifyHostKeyDNS` still works on a properly configured NixOS host after this PR. It just goes through glibc instead of ldns.

## Nixpkgs history

ldns was turned on in [`2342298229c8` "openssh: enable ldns"](https://github.com/NixOS/nixpkgs/commit/2342298229c864082f38580ae7a5b54525095f5d) (Oct 2023):

> ldns is used for validating DNSSEC responses. With ldns enabled, using
> SSHFP records on DNSSEC signed zones allows connecting to ssh servers
> with host keys being automatically validated.

Heads up for that author (@jcgruenhage). Their use case should keep working with a validating resolver plus `trust-ad`.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
