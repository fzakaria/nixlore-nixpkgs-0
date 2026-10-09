From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headroom: init at 0.42.0
Date: Fri, 09 Oct 2026 09:49:06 +0000
Message-ID: <569784.c6078513145@nixpkgs.nixlore.dev>
In-Reply-To: <569784@nixpkgs.nixlore.dev>
References: <569784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569784#issuecomment-6078513145
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to squash the init & update commits, and add two more changes:

- Convert to direct `pythonApplication` as so far there are no users of the Python package, other than the application; this avoids the build for additional Python versions
- Rename to just `headroom` to match the project name, the binary name and the Python package (the Python project is named `headroom-ai`, which was an appropriate name for the `pythonPackage` but not for the application)
- Replace the test home dir with `writableTmpDirAsHomeHook`
