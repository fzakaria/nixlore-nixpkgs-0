From: "Notarin Steele" <424c414e4b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib/tests: Updated module no options test
Date: Wed, 22 Apr 2026 04:58:56 +0000
Message-ID: <512256.patch.0a57ae2637b7@nixpkgs.nixlore.dev>
In-Reply-To: <512256@nixpkgs.nixlore.dev>
References: <512256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512256/commits/0a57ae2637b715e0ebf3813029104512f9700cbd
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index 515ab169fe43..5d0dea7964bb 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -204,9 +204,9 @@ checkConfigOutput '"ok"' config.result ./specialArgs-lib.nix
 
 # https://github.com/NixOS/nixpkgs/pull/131205
 # We currently throw this error already in `config`, but throwing in `config.wrong1` would be acceptable.
-checkConfigError 'It seems as if you.re trying to declare an option by placing it into .config. rather than .options.' config.wrong1 ./error-mkOption-in-config.nix
+checkConfigError 'It seems that your are providing `config` definitions in a module when no options are declared!' config.wrong1 ./error-mkOption-in-config.nix
 # We currently throw this error already in `config`, but throwing in `config.nest.wrong2` would be acceptable.
-checkConfigError 'It seems as if you.re trying to declare an option by placing it into .config. rather than .options.' config.nest.wrong2 ./error-mkOption-in-config.nix
+checkConfigError 'It seems that your are providing `config` definitions in a module when no options are declared!' config.nest.wrong2 ./error-mkOption-in-config.nix
 checkConfigError 'The option .sub.wrong2. does not exist. Definition values:' config.sub ./error-mkOption-in-submodule-config.nix
 checkConfigError '.*This can happen if you e.g. declared your options in .types.submodule.' config.sub ./error-mkOption-in-submodule-config.nix
 checkConfigError '.*A definition for option .bad. is not of type .non-empty .list of .submodule...\.' config.bad ./error-nonEmptyListOf-submodule.nix
