From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unsloth-desktop: init at 0.1.804-beta
Date: Fri, 04 Sep 2026 11:48:12 +0000
Message-ID: <559716.c5540000922@nixpkgs.nixlore.dev>
In-Reply-To: <559716@nixpkgs.nixlore.dev>
References: <559716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559716#issuecomment-5540000922
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick feedback @JohnRTitor .Yes, it's a deb app, but from what I've been able to test and gather, the only patchable executable is the Tauri UI and chrome's approach would handle this fine. The reason I went with the buildFHSEnv approach is the app's managed runtime: on first run it downloads and executes prebuilt glibc binaries under $HOME, like a uv-managed CPython, prebuilt llama.cpp binaries, and pip CUDA wheels. These would need a standard loader path to run (/lib64/ld-linux-x86-64.so.2). Furthermore,they don't exist at build time, so they couldn't be 'patchelf-ed'. Per my understanding, Chrome never executes runtime-downloaded executables.

As for sudo: nothing in the tested first-run flow seems to invoke it. the in-app installer stays entirely under $HOME (venv, llama.cpp, models), and the deb's postinst is never executed.
