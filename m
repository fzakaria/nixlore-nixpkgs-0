From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/acme: automatic certificate renewal fails with outdated .lego files
Date: Sun, 05 Oct 2025 18:06:38 +0000
Message-ID: <448921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448921
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

Having outdated files in `/var/lib/acme/.lego/<domain>` cause certificate renewal attempts to fail.

### Steps to reproduce

Note: I'm using `ymstnt.com` as the domain as I have the outdated files for it. I marked censored data with `***`.

1. Have outdated files in `/var/lib/acme/.lego/ymstnt.com/`. Our data (exlucding the private key) can be downloaded from [ymstnt.com.zip](https://github.com/user-attachments/files/22711198/ymstnt.com.zip)
Inside that getting the cert URL from `748661661a99cbbf91d5/ymstnt.com.json` and visiting it results in "Certificate not found": https://acme-v02.api.letsencrypt.org/acme/cert/045346696715e9e9919bf118ea42b306da53
2. Enable Let's encrypt certificates for `ymstnt.com`:
```nix
{
  security.acme = {
    acceptTerms = true;
    defaults.email = "***";
  };

  services.nginx = {
    enable = true;
    virtualHosts."ymstnt.com" = {
      enableACME = true;
      forceSSL = true;
      extraConfig = ''
        location / {
          return 200 'Hello, World!';
        }
      '';
    };
  };

  networking.firewall.allowedTCPPorts = [
    80
    443
  ];
}
```
3. Switch to configuration or restart the `acme-order-renew-ymstnt.com.service` service
4. Observe the error:
```console
acme: error: 404 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-order :: urn:ietf:params:acme:error:malformed :: Could not validate ARI 'replaces' field :: request included `replaces` field, but no current certificate with serial "045346696715e9e9919bf118ea42b306da53" exists`
```
### Expected behaviour

Automatic renewal works, or the error message includes more helpful information

### Screenshots

_No response_

### Relevant log output
```console
Oct 05 19:08:59 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: Waiting to acquire lock in /run/acme/
Oct 05 19:08:59 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + set -euo pipefail
Oct 05 19:08:59 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + echo bf1979b178af9bd3b97a
Oct 05 19:08:59 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + cmp -s domainhash.txt certificates/domainhash.txt
Oct 05 19:08:59 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + '[' -e certificates/ymstnt.com.key ']'
Oct 05 19:08:59 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + '[' -e certificates/ymstnt.com.crt ']'
Oct 05 19:08:59 raspi-doboz acme-order-renew-ymstnt.com-start[1785702]: ++ find accounts -name ***.key
Oct 05 19:09:00 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + '[' -n accounts/acme-v02.api.letsencrypt.org/***/keys/***.key ']'
Oct 05 19:09:00 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + lego --accept-tos --path . --email ***.org --http --http.webroot /var/lib/acme/acme-challenge --server https://acme-v02.api.letsencrypt.org/directory --key-type ec256 -d ymstnt.com renew --no-random-sleep --days 30
Oct 05 19:09:00 raspi-doboz acme-order-renew-ymstnt.com-start[1785703]: 2025/10/05 19:09:00 [INFO] [ymstnt.com] acme: renewalInfo endpoint indicates that renewal is needed
Oct 05 19:09:00 raspi-doboz acme-order-renew-ymstnt.com-start[1785703]: 2025/10/05 19:09:00 [INFO] [ymstnt.com] acme: Trying renewal with -3410 hours remaining
Oct 05 19:09:00 raspi-doboz acme-order-renew-ymstnt.com-start[1785703]: 2025/10/05 19:09:00 [INFO] [ymstnt.com] acme: Obtaining bundled SAN certificate
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785703]: 2025/10/05 19:09:01 acme: error: 404 :: POST :: https://acme-v02.api.letsencrypt.org/acme/new-order :: urn:ietf:params:acme:error:malformed :: Could not validate ARI 'replaces' field :: request included `replaces` field, but no current certificate with serial "045346696715e9e9919bf118ea42b306da53" exists
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + is_expiration_skippable out/full.pem
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + pem=out/full.pem
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + [[ -e out/full.pem ]]
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785724]: ++ set -euxo pipefail
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785725]: ++ openssl x509 -noout -enddate
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785726]: ++ grep notAfter
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785727]: ++ sed -e 's/^notAfter=//'
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + expiration_line='May 16 14:31:55 2025 GMT'
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + [[ -n May 16 14:31:55 2025 GMT ]]
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785728]: ++ date -d 'May 16 14:31:55 2025 GMT' +%s
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + expiration_date=1747405915
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785729]: ++ date +%s
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + now=1759684141
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + expiration_s=-12278226
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + expiration_days=-142
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + [[ -142 -gt 30 ]]
Oct 05 19:09:01 raspi-doboz acme-order-renew-ymstnt.com-start[1785694]: + exit 11
Oct 05 19:09:01 raspi-doboz systemd[1]: acme-order-renew-ymstnt.com.service: Main process exited, code=exited, status=11/n/a
```
### Additional context

We have been using Let's Encrypt from 2023 to 2025 May without major issues. In May we switched to Buypass server using `sercurity.acme.defaults.server = "https://api.buypass.com/acme/directory";`. After seeing that new registrations are disabled, we tried to switch back to Let's Encrypt by deleting that server override. It resulted in the above error.

Removing `/var/lib/acme/.lego/ymstnt.com` and restarting the renewal service fixed the issue. Can this folder be regenerated on every renewal attempt or is that a bad idea? Perhaps at least a tip could be added to the error message that instructs deleting this directory?

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7-patched`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: aarch64-linux
Additional system types:
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/gep/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/gep/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/gep/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/gep/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/6vbpc8iq6qcp2acm60nk28svhqixs2n5-lix-2.93.3/share`
 - nixpkgs: `/nix/store/9rfm3gjhphdvi7qnzdsi7piw1gi4c8vp-source`

### Notify maintainers

@NixOS/acme

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/448921
