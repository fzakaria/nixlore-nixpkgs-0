From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pointcloud: init at 1.2.5
Date: Thu, 23 Oct 2025 23:30:57 +0000
Message-ID: <454969.c3439767879@nixpkgs.nixlore.dev>
In-Reply-To: <454969@nixpkgs.nixlore.dev>
References: <454969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454969#issuecomment-3439767879
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue with cross-compilation:
```
checking for .git... configure: error: cannot check for file existence when cross compiling
```
Possible fix:
```nix
substituteInPlace configure.ac --replace-fail "AC_CHECK_FILE" "dnl AC_CHECK_FILE"
```
Maybe patch would be better.
