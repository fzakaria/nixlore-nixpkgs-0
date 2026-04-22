From: "Hamled" <Hamled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-agent-acp: Use CLAUDE_CODE_EXECUTABLE
Date: Wed, 22 Apr 2026 19:06:52 +0000
Message-ID: <510435.c4299196739@nixpkgs.nixlore.dev>
In-Reply-To: <510435@nixpkgs.nixlore.dev>
References: <510435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510435#issuecomment-4299196739
X-GitHub-Login: Hamled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This, or another approach such as patching the code, may be required in order to update this package to version `0.30.0` or later.

Starting with that release, the version of the `@anthropic-ai/claude-agent-sdk` dependency used by the package bundles the Claude Code native binary and it is [used by default](https://github.com/agentclientprotocol/claude-agent-acp/blob/v0.30.0/src/acp-agent.ts#L263). I'm not familiar enough with NPM packaging to know if it's possible to patch that native binary, but if not then it will be necessary to override the path as suggested in this issue.
