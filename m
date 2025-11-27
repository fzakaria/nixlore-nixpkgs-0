From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl: add patch jar to fix terracotta
Date: Thu, 27 Nov 2025 01:31:11 +0000
Message-ID: <465171.rc2566914647@nixpkgs.nixlore.dev>
In-Reply-To: <465171.rc2565734320@nixpkgs.nixlore.dev>
References: <465171@nixpkgs.nixlore.dev> <465171.rc2565734320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465171#discussion_r2566914647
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

Yeah, it’s an issue with terracotta, and we cannot solve it here. We may need to patch terracotta to let it unload the LaunchAgent at the stop.
