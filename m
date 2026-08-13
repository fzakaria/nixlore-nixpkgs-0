From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-pi: init at 17.1.5
Date: Thu, 13 Aug 2026 15:17:41 +0000
Message-ID: <541035.c5282330142@nixpkgs.nixlore.dev>
In-Reply-To: <541035@nixpkgs.nixlore.dev>
References: <541035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541035#issuecomment-5282330142
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked a clanker to cross-review for me:

   Feature / Detail                     | #541035                                                                                                               | #552262                                                                                                                                      | Winner
  --------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------|-----------------------------------------------------------------------------------------------------------------------------------------------------|------------------------------------------------------
   Executable Format                    | Wrapper Script: Copies packages/, node_modules/, and python/ to $out/lib/oh-my-pi/ and wraps bun cli.js. Requires Bun at runtime. | Standalone Binary: Compiles omp into a single standalone binary using Bun's native executable compiler. Zero node_modules or bun needed at runtime. | #552262 🏆 (Faster startup, tiny closure, standalone)
   Native Addon Build                   | Requires unmerged napi-rs-cli_3 and a custom skip-bun-version-check.patch.                                                        | Direct Cargo build (cargo build --release -p pi-natives) into packages/natives/native/. No patches or unmerged tools required.                      | #552262 🏆 (Clean, no patches required)
   Version                              | Outdated 17.1.5                                                                                                                   | Latest 17.3.0                                                                                                                                       | #552262 🏆
   Platform Support                     | Tested only on x86_64-linux                                                                                                       | Tested & passing on x86_64-linux, aarch64-linux, aarch64-darwin (21 CI checks passing)                                                              | #552262 🏆
   Shell Completions                    | Includes installShellFiles and generates bash, zsh, and fish completions via omp completions.                                     | Missing shell completions.                                                                                                                          | #541035 🏆
   Browser Control                      | Has optional withPuppeteer ? false flag pointing to pkgs.chromium.                                                                | Missing optional withPuppeteer flag.                                                                                                                | #541035 🏆

And of course it is idiotic, like its judgement for platform support, and also this is nixpkgs we don't need to make a standalone binary (also it said "tiny closure" which is obviously fucking moronic), so i'll also do like you
