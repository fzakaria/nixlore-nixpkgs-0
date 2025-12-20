From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpm: refactor fetchDeps and configHook to top-level attributes
Date: Sat, 20 Dec 2025 10:31:53 +0000
Message-ID: <469437.c3677704208@nixpkgs.nixlore.dev>
In-Reply-To: <469437@nixpkgs.nixlore.dev>
References: <469437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469437#issuecomment-3677704208
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Perhaps I should have used the customization interface, instead of updating args within the function call. I think I forgot to add parenthesis to the update.

i.e.

```diff
             { ... }@args:
-            fetchPnpmDeps args
+            fetchPnpmDeps (args
             // {
               pnpm = pnpm';
-            }
+            })
```
