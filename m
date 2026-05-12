From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Use runtime instruction dispatch for massive speedups
Date: Tue, 12 May 2026 21:42:42 +0000
Message-ID: <518204.c4435072384@nixpkgs.nixlore.dev>
In-Reply-To: <518204@nixpkgs.nixlore.dev>
References: <518204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518204#issuecomment-4435072384
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> People can just read this PR if they really care

This need for archeology is exactly what should be avoided. The code should describe what is, and why. It should make sense no matter if you have a git repo or a tarball at hand. One should not need to have to dig into git or Github to figure out why a flag is given. That is a bug in a lot of nixpkgs, and I think it's a good thing that during review we're starting to require more "comment why this flag is right for nixpkgs".

> If you want to have these flags enabled then you should follow what conditions they used upstream and allow users to overwrite them with attrs. These flags should probably also be near the end where the reset of them are.

Yes, the upstream build for CPUs do give `-DGGML_BACKEND_DL=ON -DGGML_CPU_ALL_VARIANTS=ON` that I am adding, see here:

* https://github.com/ggml-org/llama.cpp/blob/a9883db8ee021cf16783016a60996d41820b5195/.devops/cpu.Dockerfile#L17
* https://github.com/ggml-org/llama.cpp/blob/a9883db8ee021cf16783016a60996d41820b5195/.devops/cuda.Dockerfile#L26

> allow users to overwrite them with attrs

@yuannan OK, done -- please take another look!
