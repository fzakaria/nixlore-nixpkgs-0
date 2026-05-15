From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libarcus: fix build for GCC 15
Date: Fri, 15 May 2026 18:53:39 +0000
Message-ID: <520442.c4462471521@nixpkgs.nixlore.dev>
In-Reply-To: <520442@nixpkgs.nixlore.dev>
References: <520442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520442#issuecomment-4462471521
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ModuleNotFoundError: No module named 'PyQt5'
```

when trying to `import Arcus`.

Python packages typically have `pythonImportsCheck` set as a last resort to catch missing dependencies, especially if they cannot use `pythonRuntimeDepsCheck`.

The derivation could generally use some cleanup. Just as an example, `distutils` in `propagatedBuildInputs` is probably incorrect.
