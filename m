From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.comet-ml: 3.55.0 -> 3.58.1
Date: Tue, 16 Jun 2026 10:29:40 +0000
Message-ID: <532236.rc3419983414@nixpkgs.nixlore.dev>
In-Reply-To: <532236.rc3419546806@nixpkgs.nixlore.dev>
References: <532236@nixpkgs.nixlore.dev> <532236.rc3419546806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532236#discussion_r3419983414
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comet-ml/default.nix b/pkgs/development/python-modules/comet-ml/default.nix

Hmm, There is some test code included in a `tests/` subdir in the PyPI package, and it contains `unittest`-based code that pulls in a _lot_ of extra deps:
```
    boto3
    gymnasium
    metaflow
    pandas
    pyarrow
    ray
    sagemaker
    scikit-learn
    spacy
    torch
```

And when the test deps are in place, it doesn't appear to run any tests in the end after all:
```
       > Executing unittestCheckPhase
       > unittest flags: ''
       > sagemaker.config INFO - Not applying SDK defaults from location: /etc/xdg/sagemaker/config.yaml
       > sagemaker.config INFO - Not applying SDK defaults from location: /homeless-shelter/.config/sagemaker/config.yaml
       >
       > ----------------------------------------------------------------------
       > Ran 0 tests in 0.000s
       >
       > NO TESTS RAN
```

I'll add the `versionCheckHook`, but not bother with the `unittestCheckHook`.
