From: "sandydoo" <sandydoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hercules-ci-agent: Fix build on aarch64-darwin
Date: Fri, 28 Nov 2025 22:26:48 +0000
Message-ID: <463879.c3590636743@nixpkgs.nixlore.dev>
In-Reply-To: <463879@nixpkgs.nixlore.dev>
References: <463879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463879#issuecomment-3590636743
X-GitHub-Login: sandydoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why was this working fine with 9.8.4 then?

@sternenseemann it actually worked fine with both 9.8.4 and 9.10.3. 
These versions use the new linker machinery, but the build issues only appeared after the darwin team updated the default apple SDK. This included an update to dyld, which would be the likely culprit imo.
I've bisected the commits to roughly that timeline, but I don't have the compute to give an exact commit.
