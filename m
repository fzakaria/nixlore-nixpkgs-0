From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: cleanup, fix cuda build
Date: Mon, 07 Sep 2026 21:38:11 +0000
Message-ID: <561033.c5575862879@nixpkgs.nixlore.dev>
In-Reply-To: <561033@nixpkgs.nixlore.dev>
References: <561033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561033#issuecomment-5575862879
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reading through the options, it looks like if CUDA is missing, the build will continue with a warning. Might be worth adding a `postConfigure` check that verifies that `USE_CUDA` is still `ON` for the cases where `cudaSupport` is enabled.
