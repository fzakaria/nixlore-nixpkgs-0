From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cliproxyapi: init at 7.2.146
Date: Sun, 02 Aug 2026 22:12:03 +0000
Message-ID: <532540.rc3700434349@nixpkgs.nixlore.dev>
In-Reply-To: <532540.rc3698671206@nixpkgs.nixlore.dev>
References: <532540@nixpkgs.nixlore.dev> <532540.rc3698671206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532540#discussion_r3700434349
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix

I don't think the manual `cd` + run will work because the token is written owned by root (or into root's `~/.cli-proxy-api`). The daemon is running as `cliproxyapi`, so it won't be able to read that.

The intended solution is to use the management API:
```nix
services.cliproxyapi.settings.remote-management.secret-key._secret = "/run/secrets/cliproxyapi-mgmt-key";
```
```bash
curl -H "Authorization: Bearer <key>" http://127.0.0.1:8317/v0/management/anthropic-auth-url
```
Alternatively, you can use upstream's CLI login by putting it on `PATH` and running it as the service user:
```nix
environment.systemPackages = [ config.services.cliproxyapi.package ];
```
```bash
sudo -u cliproxyapi cliproxyapi -config /var/lib/cliproxyapi/config.yaml --claude-login
```
Let me document these in the module
