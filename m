From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS test disk timeout, kernel panic
Date: Wed, 06 May 2026 18:11:54 +0000
Message-ID: <514181.c4390745721@nixpkgs.nixlore.dev>
In-Reply-To: <514181@nixpkgs.nixlore.dev>
References: <514181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514181#issuecomment-4390745721
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use case is that the NixOS tests don't run reliably on GitLab's CI runners. I tried removing everything not absolutely required for the tests to pass, and it worked for a while. But they were flaky, and got worse over time. With this recent nixpkgs update they stopped working entirely. After [re-enabling udev](https://gitlab.com/engmark/root/-/merge_requests/1238) they seem to only ever pass locally, and not in CI.

If there are any tricks to getting NixOS tests to pass reliably in container-based CI runners like on GitLab, I'd love to know. I've converted a couple of the simpler tests to use NixOS test containers rather than VMs, but unfortunately that doesn't work for the more complex tests.
