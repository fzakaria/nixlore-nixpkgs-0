From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] depmod: add override option
Date: Wed, 23 Jul 2025 07:26:03 +0000
Message-ID: <426290.c3106257033@nixpkgs.nixlore.dev>
In-Reply-To: <426290@nixpkgs.nixlore.dev>
References: <426290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426290#issuecomment-3106257033
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR writes a single depmod configuration file. Options have been introduced to write this file in a structured manner using nix.

In addition to actually creating the file, the options are checked for minimal meaningfulness during compilation. If obvious errors are found, a corresponding error message is displayed.

**What is the use case?**

A user or a nixpkgs app maintainer wants or has to override a kernel module.

**When is overriding a kernel module / selecting a specific kernel module useful?**

- When a shipped module is e.g., out of date, and a new module is available (either closed source or public source)
- When testing patches for a kernel module (no need to recompile all packages)
- When multiple packages provide the same kernel module


Please let me know how writing a single depmod configuration file is over-engineered.
