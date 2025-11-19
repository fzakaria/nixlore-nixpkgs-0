From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versionCheckHook: Check for --version first
Date: Wed, 19 Nov 2025 17:26:52 +0000
Message-ID: <463218.r3483949696@nixpkgs.nixlore.dev>
In-Reply-To: <463218@nixpkgs.nixlore.dev>
References: <463218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463218#pullrequestreview-3483949696
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I went ahead and run research AI agents:

Gemini:

> The Dominant Pattern: The GNU style of --version (exclusively for metadata) and --help (exclusively for instruction) is the overwhelming norm.
> 
> The Modern Shift: A "Hybrid" pattern is emerging, primarily in Rust-based tooling, where version info is displayed in both locations. This accounts for roughly 15-20% of newer tools but does not displace the dedicated version flag.

Gemini 2:

> Based on the analysis of 108 common Linux tools, the findings are as follows:
> 
> Approximately 93% of the analyzed tools provide their version number when the --version flag (or an equivalent such as -V or -v) is used.
> 
> Approximately 53% of these tools also include their version number within the output of the --help flag (or display it when the command is invoked with invalid options or by default).

ChatGPT:

> Percentage statistics: Out of our sample of 24 tools, about 25% (roughly one-quarter) included their version number in the --help output. These were mainly interactive or user-facing tools like Bash, Wget, Apt, Vim, and Nano. In contrast, almost all tools (around 95% of those sampled) provided a dedicated --version flag (or equivalent -V) to display the version info. Only very few exceptions (≈5%) lacked a version flag (for example, the minimalist shell dash).

Based on that, I am convinced this is a positive change.

Reviewed-by: Zaczero <Zaczero@users.noreply.github.com>
