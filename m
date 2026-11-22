From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-paperless-exporter: init at 0.0.10
Date: Sun, 22 Nov 2026 02:32:36 +0000
Message-ID: <582477.r6009771508@nixpkgs.nixlore.dev>
In-Reply-To: <582477@nixpkgs.nixlore.dev>
References: <582477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582477#pullrequestreview-6009771508
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on `x86_64-linux` against PR head `2b1a557`.

* The package builds successfully and the test suite passes.
* I also performed a runtime test against a real Paperless-ngx instance, running the exporter as a `DynamicUser` and providing the API token via a file configured through `LoadCredential`.
* The exporter exposes the same 80 metric names as my local package of the same version. Additionally, it exposes `process_start_time_seconds`.
* `prometheus_paperless_exporter_build_info` correctly reports `version="0.0.10"`.

One minor, purely cosmetic observation: The exporter sets `version.Branch` to the tag (`v0.0.10`). Upstream GoReleaser uses `{{.Branch}}` for this field, which would normally not contain the tag in a tag-based build. This is not a functional issue and certainly not a blocker.

Overall, everything looks good to me. Tested successfully.

The testing and analysis were done with the help of Claude Code (Claude Opus 5.5); I wrote this review in German and machine-translated it.

Reviewed-by: tioan <tioan@users.noreply.github.com>
