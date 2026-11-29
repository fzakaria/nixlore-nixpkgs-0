From: "thadguidry" <thadguidry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] VM tests for Archlinux
Date: Sun, 29 Nov 2026 10:03:29 +0000
Message-ID: <589203.c7254178139@nixpkgs.nixlore.dev>
In-Reply-To: <589203@nixpkgs.nixlore.dev>
References: <589203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589203#issuecomment-7254178139
X-GitHub-Login: thadguidry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> What would be the purpose of integrating with Docker.sbx? I'm not sure I understand fully the motivations of reusing Incus which is a great piece of software but is oriented towards production workloads and this is a test driver. How do you tie those two together?

A few things that are problematic currently and Docker.sbx helping, with/without Incus:

1. I dont see a path for providing isolated sandboxes for tests were my AI agents can run tests and use an MCP, while having granular control over networking and filesystems.
2. Keeping the test driver sandbox, say Docker.sbx, and moving it from a local dev path into the final cloud environment, while preserving the filesystem.
3. Defining my credentials, network rules I need for certain tests across VMs and Container clusters.
4. Docker.sbx gives me a further security boundary when we run untrusted packages and testing them with/without AI agents.

Incus is an easier path for defining the host VMs (running many Docker.sbx's) and containers (running apps or services needed for tests).  And defining the custom networks needed to tie them together.  The host VMs and Containers sometimes run proprietary hardware through passthrough.

Does that help?
