From: "Emin017" <Emin017@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys-slang: init at 0-unstable-2025-12-15
Date: Sun, 11 Jan 2026 13:06:13 +0000
Message-ID: <472800.rc2679526974@nixpkgs.nixlore.dev>
In-Reply-To: <472800.patch.ca86215dbdf6@nixpkgs.nixlore.dev>
References: <472800@nixpkgs.nixlore.dev> <472800.patch.ca86215dbdf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472800#discussion_r2679526974
X-GitHub-Login: Emin017
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yo/yosys-slang/package.nix b/pkgs/by-name/yo/yosys-slang/package.nix

In yosys-slang, `cmake/GitRevision.cmake` runs `git -C <dir> rev-parse HEAD` to retrieve the commit IDs of both the main repository and `third_party/slang`. These values are used in `src/CMakeLists.txt` to generate `version.h`, which causes the hash of the build outputs to differ on every build.

I think we can remove the `leaveDotGit = true` option for now, so that the version information becomes `unknown`(But this can fix hash mismatch). After that, we may need to make some changes upstream to fix this generation issue properly.

@luciengaitskell Could you try removing the `leaveDotGit = true` option first?
