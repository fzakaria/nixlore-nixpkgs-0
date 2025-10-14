From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctranslate2: fix CMake 4 compatibility
Date: Tue, 14 Oct 2025 18:00:43 +0000
Message-ID: <450313.c3403022389@nixpkgs.nixlore.dev>
In-Reply-To: <450313@nixpkgs.nixlore.dev>
References: <450313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450313#issuecomment-3403022389
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build works, anything in the interval `[3.5,3.10)` currently works but is on the chopping block for the next round of cmake compatibility drops:
```
ctranslate2> CMake Deprecation Warning at CMakeLists.txt:1 (cmake_minimum_required):
ctranslate2>   Compatibility with CMake < 3.10 will be removed from a future version of
ctranslate2>   CMake.
ctranslate2>
ctranslate2>   Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
ctranslate2>   to tell CMake that the project requires at least <min> but has been updated
ctranslate2>   to work with policies introduced by <max> or earlier.
ctranslate2>
ctranslate2>
```
Seeing as upstream is working on a bump to 3.10 cmake min version, we may get away with ignoring this and just doing a regular version bump later. There is no immediate need to change anything.
