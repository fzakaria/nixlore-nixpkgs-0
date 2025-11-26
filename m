From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: add patch jar to fix terracotta
Date: Wed, 26 Nov 2025 16:48:31 +0000
Message-ID: <465171.rc2565734320@nixpkgs.nixlore.dev>
In-Reply-To: <465171.patch.ab9788d65b4a@nixpkgs.nixlore.dev>
References: <465171@nixpkgs.nixlore.dev> <465171.patch.ab9788d65b4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465171#discussion_r2565734320
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hm/hmcl/0003-nix-skip-terracotta-existence-check-on-darwin.patch b/pkgs/by-name/hm/hmcl/0003-nix-skip-terracotta-existence-check-on-darwin.patch
> @@ -0,0 +1,27 @@
> [...]
> +@@ -45,10 +45,6 @@ public final class MacOSProvider implements ITerracottaProvider {
> +     public Status status() throws IOException {
> +         assert binary != null;
> +
> +-        if (!Files.exists(Path.of("/Applications/terracotta.app"))) {
> +-            return Status.NOT_EXIST;
> +-        }
> +-

~~It seems this patch did not work on darwin. I will have a look tomorrow.~~

It looks like the issue is with Terracotta.
```
[00:53:02] [@.util.platform.SystemUtils.onLogLine/INFO] [UI]: Failed to start daemon: Process 'launchctl' failed: ExitStatus(unix_wait_status(1280))
```
