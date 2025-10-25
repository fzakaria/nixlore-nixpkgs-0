From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.numpy{_1}: remove blas dependencies on darwin
Date: Sat, 25 Oct 2025 02:04:36 +0000
Message-ID: <455045.c3445474338@nixpkgs.nixlore.dev>
In-Reply-To: <455045@nixpkgs.nixlore.dev>
References: <455045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455045#issuecomment-3445474338
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noted on having a shim blas implementation for Accelerate to allow to swap them if needed. I will look into it.

But also note that the package right now already builds with Accelerate; I only clean up dependencies here (so that I don't have to pull 1GB of libraries for no reason). Meaning, if you think Accelerate should not be the default for numpy, we'll need some explicit change here. (I personally think numpy folks know better - and they prefer Accelerate in their build system. I don't think `conda` preference should guide us here.)

btw scipy is different since they do not default to Accelerate, at least for how we build the library.

---

Marking this and scipy PRs draft for now until I find time to deal with it.
