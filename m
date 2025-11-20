From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Thu, 20 Nov 2025 01:07:19 +0000
Message-ID: <461605.c3555294129@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3555294129
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Nov 19 19:34:34 racecar open-webui[938132]: │ ❱   31 from langchain.text_splitter import RecursiveCharacterTextSplitter, T │
> Nov 19 19:34:34 racecar open-webui[938132]: │     32 from langchain_text_splitters import MarkdownHeaderTextSplitter       │
> ```
> 
> `text_splitter`, singular form...

Got it. Thank you.

I was able to reproduce this with `nix-build -A open-webui.tests`

The problem is that `open-webui` [pins a couple of ancient versions](https://github.com/open-webui/open-webui/blob/e0d5de16978786b8a7538adf1efcde5258f38faf/pyproject.toml#L57-L58):
```sh
    "langchain==0.3.27",
    "langchain-community==0.3.29",
```
and has skipped all the API refactoring since then. It may work if you're loading via `PyPi`, but it's not compatible with the way we keep updating.

The `langchain.text_splitter` issue can be fixed with a simple substitution to `langchain_text_splitters`. But then you'll encounter `No module named 'langchain.retrievers'` which needs to replace `langchain` with `langchain-classic` and patch a couple of imports in `open_webui/retrieval/utils.py`. And so on.

I hate to say it, but the real solution is to go fix things upstream. There's only so much we can do to keep aging packages on life-support.
