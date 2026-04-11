From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocelot: init at 0.5.2
Date: Sat, 11 Apr 2026 01:27:04 +0000
Message-ID: <508434.c4227610700@nixpkgs.nixlore.dev>
In-Reply-To: <508434@nixpkgs.nixlore.dev>
References: <508434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508434#issuecomment-4227610700
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tbutter 

The issue was caused by a missing `flush` call after `write_all`. On high-latency systems such as CI, the data was not persisted to disk before the subsequent read operation. This has been addressed by updating the test cases to ensure proper synchronization.

Thanks for your guidance and review.

https://github.com/xrelkd/nixpkgs-review-gha/actions/runs/24271295032/job/70877074671
