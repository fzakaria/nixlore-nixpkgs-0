From: "bryango" <bryango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tectonic-unwrapped: small change to v2 test comment
Date: Sun, 17 May 2026 07:13:34 +0000
Message-ID: <521108.c4469697497@nixpkgs.nixlore.dev>
In-Reply-To: <521108@nixpkgs.nixlore.dev>
References: <521108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521108#issuecomment-4469697497
X-GitHub-Login: bryango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw I asked GPT 5.5 to test & analyze the failure in codex, and it suggests:

> The reason sandboxing matters: on Darwin, `watchexec` goes through `notify`, which pulls in the macOS `fsevent-sys` backend. That backend depends on macOS FSEvents service delivery. Inside the Nix Darwin sandbox, the watcher can apparently initialize, but it never receives path-change events for the temp project. With `sandbox = false`, those host OS file events arrive normally, so the same test succeeds.

... which may or may not be correct but it sounds reasonable to me. Though I don't see a way to fix this other than simply skipping the test.
