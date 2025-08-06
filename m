From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babashka: Set DEPS_CLJ_TOOLS_VERSION
Date: Wed, 06 Aug 2025 06:10:22 +0000
Message-ID: <431336.c3157529451@nixpkgs.nixlore.dev>
In-Reply-To: <431336@nixpkgs.nixlore.dev>
References: <431336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431336#issuecomment-3157529451
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm I'm not sure this patch makes sense: The failing repro case from the linked issue refers to a `deps.clj` version which expects a certain version of clojure tools. Setting it to whatever version the invoking babashka was built with is quite arbitrary and may lead to surprising behavior. See the [documentation for `DEPS_CLJ_TOOLS_VERSION`](https://github.com/borkdude/deps.clj?tab=readme-ov-file#deps_clj_tools_version):

> This project assumes a specific version of the tools jar. However, it can be desirable to up- or downgrade the targetted tools jar in case of bug fixes or bugs in newer versions. Be aware that the code of this project is written with a specific version of the tools jar in mind, so use this at your own risk. Given that there isn't a lot of churn in the bash code that this project replaces, the risk should be relatively low.
