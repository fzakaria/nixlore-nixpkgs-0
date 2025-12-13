From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] renode: dotnet sdk 6 -> 9
Date: Sat, 13 Dec 2025 19:12:21 +0000
Message-ID: <470522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470522
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **renode: dotnet sdk 6 -> 9**

When we pass the `TargetFrameworks` in `dotnetFlags` we got some weird
unexpected behavior, the `generateAssemblyInfo.sh` wasn't executed,
AssemblyInfo is not generated and we hit [this](https://github.com/renode/renode/blob/master/src/Renode/Program.cs#L161) exception.

But this `generateAssemblyInfo` script only replaces version and commit
rev in a `.template` file to generate a `.cs` file. We can do this step
via Nix and everything works correctly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/470522
base-commit: 860a8446fce35924d49809a0a61b61afaf13f325
