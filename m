From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Mon, 13 Oct 2025 15:28:52 +0000
Message-ID: <442387.c3397994690@nixpkgs.nixlore.dev>
In-Reply-To: <442387@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#issuecomment-3397994690
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's put it this way: What is the argument *for* introducing this change? Is it because the lib function is shorter?

Not so in the specific case:

```diff
-    BUILD_SPHINX_HTML = ${if enableDocs then "YES" else "NO"}
+    BUILD_SPHINX_HTML = ${lib.toUpper (lib.boolToYesNo enableDocs)}
```

There is no motivation given in neither the PR description, nor the commit message. Without a motivation *for* the change, it is unfair to require "more" from the reviewers.
