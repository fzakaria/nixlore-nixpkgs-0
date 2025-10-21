From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/README: add github-script policy
Date: Tue, 21 Oct 2025 13:22:53 +0000
Message-ID: <453985.c3426629233@nixpkgs.nixlore.dev>
In-Reply-To: <453985@nixpkgs.nixlore.dev>
References: <453985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453985#issuecomment-3426629233
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to everything that Wolfgang argued above, which I agree with, I have to double down on my own perspective about reviewing the new CI code versus the bash CI code. 

The real challenge is that bash has an extensive surface area of implicit behaviors that interact in non-obvious ways. I need to verify proper quoting around variable expansions, understand whether you’re dealing with the test command `[` or the bash keyword `[[`, and trace how exit codes propagate through pipelines and subshells. The language resists static analysis in fundamental ways, so I can’t rely on tooling to catch issues the way I would with strongly-typed compiled languages. Tools like shellcheck are valuable, but they can only catch a subset of potential issues because so much depends on runtime context and the actual data flowing through your commands. And in our CI, even shellcheck isn't readily available at hand.

The documentation landscape also presents challenges. I often need to cross-reference the bash manual, POSIX specifications, and community knowledge bases to determine the semantics of particular constructs are in the first place... let alone whether they’ll behave differently across environments. Complex scripts with heavy use of parameter expansion, process substitution, and pipeline chains require careful analysis to understand both intent and correctness. This isn’t to diminish bash’s utility—it remains an excellent tool for its domain—but effective code review in bash demands a level of detail-oriented scrutiny and deep language knowledge that exceeds what’s typically required for even notoriously "wat‽" languages like JavaScript.

Another significant factor is bash’s limitation to primitive data structures—essentially strings, arrays, and associative arrays. JavaScript provides rich object models where you can encapsulate data with behavior, define clear interfaces, and leverage type systems (even dynamic ones) to make code intent explicit. I see objects with methods, clear data transformations, and structured error handling. In bash, everything ultimately reduces to text manipulation, which means you’re constantly parsing and validating data inline. There’s no `.parse()` method that returns a well-defined object—instead, you’re using `cut`, `awk`, or parameter expansion to extract fields, hoping the input format hasn’t changed. This lack of abstraction makes it difficult to review for correctness because I can’t reason about well-defined types or contracts; I'm always tracking raw strings and their various transformations through the script’s execution flow.​​​​​​​​​​​​​​​​

For this specific domain, I'm in pretty strong agreement that bash is not the right language for future additions.
