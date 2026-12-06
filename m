From: "Harsh-Kashyap" <Harsh-Kashyap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cloudflare-warp: 2026.3.846.0 fails to download (404 Not Found)
Date: Sun, 06 Dec 2026 10:07:42 +0000
Message-ID: <598270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598270
X-GitHub-Login: Harsh-Kashyap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Building `cloudflare-warp` (`2026.3.846.0`) fails because Cloudflare removed the `.deb` file from their APT pool, returning HTTP `404 Not Found`.

### Steps to reproduce

Build `cloudflare-warp` on `x86_64-linux` (NixOS 26.05):
```sh
NIXPKGS_ALLOW_UNFREE=1 nix-build '<nixpkgs>' -A cloudflare-warp --impure
```
### Error log
```text
trying [https://pkg.cloudflareclient.com/pool/noble/main/c/cloudflare-warp/cloudflare-warp_2026.3.846.0_amd64.deb](https://pkg.cloudflareclient.com/pool/noble/main/c/cloudflare-warp/cloudflare-warp_2026.3.846.0_amd64.deb)
curl: (22) The requested URL returned error: 404
error: cannot download cloudflare-warp_2026.3.846.0_amd64.deb from any mirror
error: Cannot build '/nix/store/v1qiw2qf3nalnxf4armfya2nksgcbjbi-cloudflare-warp_2026.3.846.0_amd64.deb.drv'.
```
### Additional context

* System: `x86_64-linux` (`nixos-26.05.15642.64ac961a07ff`)
* The package needs a version/hash bump to the latest release available in `https://pkg.cloudflareclient.com/pool/noble/main/c/cloudflare-warp/` (and backported to `release-26.05` if applicable).

### Notify maintainers

@marcusramberg  @ap-1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/598270
