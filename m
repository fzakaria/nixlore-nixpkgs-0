From: "DavidFair" <DavidFair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/nfsd: RPCSEC/GSS credential too large - please use gssproxy
Date: Sat, 06 Jun 2026 01:21:22 +0000
Message-ID: <528636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528636
X-GitHub-Login: DavidFair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

A NFS server with Kerberos auth uses `rpc.svcgssd` by default. However, this can only handle tickets <2k in size as documented here: https://lists.ubuntu.com/archives/foundations-bugs/2025-February/533892.html .

This was one of the primary reasons [gssproxy was also created](https://github.com/gssapi/gssproxy/blob/main/docs/NFS.md):
> to allow the kernel NFS server to handle big tickets like those containing a MS-PAC payload

In this case simply joining a NixOS client with a separate FreeIPA server is enough to push this ticket over the maximum. But I suspect there are other cases which exceed this 2k limit.

`gssproxy` isn't packaged or enabled despite other distros pushing users to use this by default (e.g. [Debian](https://wiki.debian.org/NFS/Kerberos))

This results in the following error in dmesg whenever a client tries to access a share:
```
kernel: RPCSEC/GSS credential too large - please use gssproxy
```
Using `services.kerberos` to setup a dedicated minimal KDC server will not run into this as the tickets are substantially smaller

### Steps to reproduce

- Have or install a freeipa server - the [quick start configuration](https://www.freeipa.org/page/Quick_Start_Guide) is enough to create tickets too large.
- Create a separate `test` user
- Enable the IPA client on a nfs-server and nfs-client:
```
  security.ipa = {
    enable = true;
    realm = "example.com";
    domain = "example.com";
    basedn = "dc=example,dc=com";
    server = "freeipa.example.com";
    certificate = pkgs.fetchurl {
      url = "http://freeipa.example.com/ipa/config/ca.crt";
      hash = lib.fakeHash;
    };
  };
```
- Get a keytab for the server:
```
kinit admin
ipa-getkeytab -s freeipa.example.com -p nfs/server.example.com -k /etc/krb5.keytab
ipa-getkeytab -s freeipa.example.com -p host/server.example.com -k /etc/krb5.keytab
```
- Get a keytab for the client
```
kinit admin
ipa-getkeytab -s freeipa.example.com -p host/client.example.com -k /etc/krb5.keytab
```
- Define a mount on the server
```
  services.nfs.server = {
    enable = true;
    exports = ''
      /tmp/nfs-test client.example.com(rw,no_root_squash,sec=krb5)
    '';
  };
```
- Mount this from the client: `mount server.example.com:/tmp/nfs-test /tmp/mnt/`
- Switch to the test user and attempt to ls the directory:
```
sudo -u test ls /tmp/mnt
```
- This will result in permission denied, in dmesg on the server the error above will appear

### Expected behaviour

- NixOS provides an option in the service to use gssproxy
- Or include a warning in `services.ipa` that tickets are too large for the current NFS `gssd` implementation to handle until `gssproxy` is packaged

### Screenshots

_No response_

### Relevant log output
```console
krb-server kernel: ------------[ cut here ]------------
krb-server kernel: RPCSEC/GSS credential too large - please use gssproxy
krb-server rpc.svcgssd[858]: WARNING: handle_nullreq: failed reading request
krb-server kernel: WARNING: CPU: 0 PID: 858 at net/sunrpc/auth_gss/svcauth_gss.c:221 rsi_request+0x70/0x80 [auth_rpcgss]
krb-server rpc.svcgssd[858]: WARNING: handle_nullreq: failed reading request

krb-server WARNING: handle_nullreq: failed reading request [Repeated 40000x]
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.32, NixOS, 26.05 (Yarara), 26.05.20260518.d445572`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `not found`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/528636
