From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.torchWithRocm / rocmPackages.miopen: ROCm training fails with MIOpen SQLite schema mismatch ("table config has no column named mode")
Date: Tue, 07 Apr 2026 10:14:56 +0000
Message-ID: <498893.c4198237697@nixpkgs.nixlore.dev>
In-Reply-To: <498893@nixpkgs.nixlore.dev>
References: <498893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498893#issuecomment-4198237697
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

think this "-DMIOPEN_USE_SQLITE_PERFDB=ON" cmakeFlag that got added in 4d2c7ad003e918b7f2b2803955bc4af1ba48b165 should just be nuked. that makes my whisperX stuff work if I also patch src/comgr.cpp in miopen better like in my branch here https://github.com/justinkb/nixpkgs/tree/miopen-fixes (added just rocrand there, some hiprtcCompileProgram invocations at runtime may require other additions too, I guess we'd add those as the issues are discovered)
