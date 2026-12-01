From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intellij-idea-oss: 2026.1.5.2 -> 2026.3.0.1 and pycharm-oss: 2026.1.5.2 -> 2026.3.0.2
Date: Tue, 01 Dec 2026 10:28:02 +0000
Message-ID: <595990.r6129405896@nixpkgs.nixlore.dev>
In-Reply-To: <595990@nixpkgs.nixlore.dev>
References: <595990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595990#pullrequestreview-6129405896
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for attempting to get the source IDEs to work again, however there are unfortunately a few factors that prevent us from going forward with this approach:

1. You did not correctly follow the AI guidelines, please re-read them:

> In the case of LLM‐based AI tooling used for commits, this must be in the form of an Assisted-by: Git commit trailer, including at least the tool name and the primary model name and version used for the contribution. A Co-authored-by: trailer does not satisfy this policy.

2. These changes are way too big to be done by an LLM. We need a human to be accountable for these changes. You will need to add yourself as a maintainer and maintain these changes going forward and I would need you to convince me that you can maintain the changes in this PR in the future, without an LLM. 

3. We can not maintain patches to make a build system work that upstream no longer supports. We need to switch to Bazel, if upstream also switched to Bazel.

I mean no disrespect, but I have already [created a PR](https://github.com/NixOS/nixpkgs/pull/531637) in the past with Claude to migrate to Bazel and have closed it because I was myself not confident that I could maintain it myself. Fixing the OSS builds with an LLM is not hard, no matter Bazel or JPS. Making sure the scope of the changes on the nixpkgs side is manageable by humans is.
