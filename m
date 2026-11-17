From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: explicitly allow AI for limited copy editing
Date: Tue, 17 Nov 2026 04:45:57 +0000
Message-ID: <589256.rc4595425455@nixpkgs.nixlore.dev>
In-Reply-To: <589256.patch.dbfa7ac3eb59@nixpkgs.nixlore.dev>
References: <589256@nixpkgs.nixlore.dev> <589256.patch.dbfa7ac3eb59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589256#discussion_r4595425455
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/CONTRIBUTING.md b/CONTRIBUTING.md
> @@ -965,7 +965,7 @@ The following situations are fully or partially exempt:
>  
>  * Use of standard community automation is exempt, such as `nix-update`, the official Nixpkgs CI bots, the @r-ryantm update bot, other maintainer‐approved bots that run update scripts, and the Nixpkgs security tracker bot.
>  
> -* Use of AI tools for research, testing, debugging, or private review is out of scope, if no substantial amount of their output is included in the resulting contribution.
> +* Use of AI tools for research, testing, debugging, copy editing, or private review is out of scope, if no substantial amount of their output is included in the resulting contribution.

We want to allow this:

```mermaid
flowchart LR
author -- draft --> LLM -- feedback --> author --> GitHub
```

We don't want to allow this (right?):

```mermaid
flowchart LR
author -- draft --> LLM -- output --> GitHub
```

I fear both of these could be interpreted as using an AI tool for ‘copy editing’.

So, perhaps this?

```suggestion
* Use of AI tools for research, testing, debugging, or private review (for feedback on code or prose writing) is out of scope, if no substantial amount of their output is included in the resulting contribution.
```
