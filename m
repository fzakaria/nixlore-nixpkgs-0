From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kiro-cli: run all commands through a single FHS environment
Date: Wed, 12 Aug 2026 06:26:17 +0000
Message-ID: <551010.c5263146102@nixpkgs.nixlore.dev>
In-Reply-To: <551010@nixpkgs.nixlore.dev>
References: <551010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551010#issuecomment-5263146102
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some more research, I now believe that this PR was doing the wrong thing, so I updated it to solve the problem differently.

Let me describe the **status quo**, master branch, without this PR.

This package has three env derivations: kiro-cli, kiro-cli-chat, and kiro-cli-term. Each is a `buildFHSEnv` producing one bwrap wrapper.
Each of these is a separate license-checked unit, and all three declare themselves to be unfree.
Hence, to install Kiro CLI, a user has to add four entries (kiro-cli, kiro-cli-unwrapped, kiro-cli-chat, and kiro-cli-term) to their unfree allowlist.

However, kiro-cli-chat and kiro-cli-term are separate executables implementing different modes of the one program.
So they do not need to be separate derivations: we can assert that all three use one FHS environment.
A base FHS env (standard glibc loader + libstdc++/libgcc_s for the embedded bun) is a superset requirement for any glibc binary.

The benefit of one FHS environment is that it reduces unfree allowlisting from four to two and keeps the user from having to know the internal command names to install Kiro CLI.

To go any further and reduce from two to one unfree entry would require hiding the unfree license on the unwrapped or wrapped derivations, which is not idiomatic.

I believe **consolidating the three env derivations into one**, hence going from four allowlist entries to two, is the best solution.
I updated this PR to do this.

Auto-updatability is not affected by license anyway -- the update bot runs with `allowUnfree`.
