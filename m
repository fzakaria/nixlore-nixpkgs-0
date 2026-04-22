From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] go-toml: drop erroneous allowGoReference
Date: Wed, 22 Apr 2026 09:47:03 +0000
Message-ID: <512319.patch.d5551849a5cc@nixpkgs.nixlore.dev>
In-Reply-To: <512319@nixpkgs.nixlore.dev>
References: <512319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512319/commits/d5551849a5cc759afc706f87feef4a3f28d3ac6a
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

allowGoReference was added in 5a69b0b3c4a (2024-04-29) with the
comment 'allowGoReference adds the flag -trimpath'.  This is
backwards: allowGoReference = true *disables* -trimpath and *allows*
the Go compiler to remain in the runtime closure (257 MiB).

The package builds and passes all tests without it.  Dropping it
re-enables -trimpath and shrinks the runtime closure from 263.6 MiB
to 8.6 MiB.
---
 pkgs/by-name/go/go-toml/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/go/go-toml/package.nix b/pkgs/by-name/go/go-toml/package.nix
index e18ac104f70d..5ea5e58c51ea 100644
--- a/pkgs/by-name/go/go-toml/package.nix
+++ b/pkgs/by-name/go/go-toml/package.nix
@@ -25,10 +25,6 @@ buildGoModule {
     "cmd/tomltestgen"
   ];
 
-  # allowGoReference adds the flag `-trimpath` which is also denoted by, go-toml's goreleaser config
-  #  <https://github.com/pelletier/go-toml/blob/a3d5a0bb530b5206c728eed9cb57323061922bcb/.goreleaser.yaml#L13>
-  allowGoReference = true;
-
   ldflags = [
     "-s"
     "-w"
