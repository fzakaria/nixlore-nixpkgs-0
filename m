From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: ban most LLM prose
Date: Sat, 07 Nov 2026 13:29:30 +0000
Message-ID: <581542.rc4501918233@nixpkgs.nixlore.dev>
In-Reply-To: <581542.patch.ef5fe2b16f5b@nixpkgs.nixlore.dev>
References: <581542@nixpkgs.nixlore.dev> <581542.patch.ef5fe2b16f5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581542#discussion_r4501918233
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -945,14 +950,22 @@ The following situations are fully or partially exempt:
> [...]
>  * Use of automation in a contribution clearly marked as not being ready for merge (e.g. a draft pull request) is exempt from the requirement for full self‐review, as long as some amount of review has been done and it is expected that the requirements will be met by the time it is marked as ready.
>    This does not waive any other requirement.
>  
>  * Use of automated tools to develop upstream software packaged inside Nixpkgs is not in scope.
>  
> +* Any form of automation (including LLMs) may be used to generate the summary (first line) or trailers (e.g. `Changelog: ...`, `Assisted-by: ...`) of a commit message.
> +  Disclosure of this is not required.
> +  Whether automation is used or not, adhering to our [commit conventions](#commit-conventions) remains required.

As I understand it, this means LLM prose is permitted in commit titles and `Not-cherry-picked-because:` descriptions. I don't think this should be permitted, but I don't want to block heuristics-based automation like Jujutsu's commit trailers from being used either.

Perhaps this section should be rewritten to display that automated PR titles produced from heuristics are permitted, while LLM PR titles are not. This is mainly because heuristics are very unlikely to get things wrong, but LLMs can hallucinate any bullshit title from the actual contents of the commit.


```suggestion
* Automation based on heuristics (such as checking for specific path names in the list of changed files) may be used to generate the title (first line) or trailers (e.g. `Changelog: ...`, `Signed-off-by: ...`) of a commit message. 
  Disclosure of this is not required.
  Whether automation is used or not, adhering to our [commit conventions](#commit-conventions) remains required.

* Commit titles and descriptions fall under the ban in the ["Use of LLM output in prose" section above](#use-of-llm-output-in-prose). LLMs are only permitted to write the `Assisted-by:` commit trailer.
```
