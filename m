From: "stephsi" <stephsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketch: 0.18.1 -> 0.21.0
Date: Sat, 14 Nov 2026 10:56:10 +0000
Message-ID: <587708.c6876225692@nixpkgs.nixlore.dev>
In-Reply-To: <587708@nixpkgs.nixlore.dev>
References: <587708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587708#issuecomment-6876225692
X-GitHub-Login: stephsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://hydra.nixos.org/job/nixpkgs/unstable/ketch.aarch64-darwin tells a different story?

In #576267 it was reported that the build for the last few version updates was failing under `sandbox=true`.
This is still the case for the latest version 0.21.0.  I thought this means that builds on hydra will also fail and thus proposed the exclusion for darwin.
Because of your comment I looked a bit more closely into sandboxing and now my understanding is that while nixpkgs-review-gha runs with default `sandbox=true`, hydra builds darwin packages with `sandbox=false`.
Thus I also ran nixpkgs-review-gha with `sandbox=false` once and the build succeeded (https://github.com/NixOS/nixpkgs/pull/576267#issuecomment-6876105440). 
So there seems to be no reason to set badplatform as I did. I am going to reverse this change.
