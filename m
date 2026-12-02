From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`symlinkJoin`:_=E2=80=9CNo_such_file_or_directory=E2=80=9D_?= =?utf-8?q?error_when_path_contains_spaces?=
Date: Wed, 02 Dec 2026 18:37:32 +0000
Message-ID: <596699.c7354896756@nixpkgs.nixlore.dev>
In-Reply-To: <596699@nixpkgs.nixlore.dev>
References: <596699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596699#issuecomment-7354896756
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix add `__structuredAttrs = true;` to your symlinkJoin invocation.

This is because of Bash word splitting, and unfortunately there is nothing else that can be done. There is no difference between whitespace & a separate path without structuredAttrs.
