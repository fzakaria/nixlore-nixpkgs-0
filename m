From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: set gl_cv_clean_version_stddef=yes on cygwin
Date: Fri, 02 Jan 2026 15:04:59 +0000
Message-ID: <468206.c3705544078@nixpkgs.nixlore.dev>
In-Reply-To: <468206@nixpkgs.nixlore.dev>
References: <468206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468206#issuecomment-3705544078
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since GCC 15 this problem now affects a lot of core gnu projects (iconv, gnupatch, gnugrep, etc).

It's fixed upstream in https://gitweb.git.savannah.gnu.org/gitweb/?p=gnulib.git;a=commitdiff;h=e529f4fbd08fa9e60c7092ba0f8cc976a735077c

Once that change rolls out, gl_cv_clean_version_stddef will no longer be used.

> This feels to me like the wrong place to put this? At at least it exposes the absurdity of our GNU-autools-specific stdenv is.

I thought about this. It's really a libc problem with newlib-cygwin, but cc-wrapper is the place where libc is abstracted in terms of setup hooks.
