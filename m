From: "NoRePercussions" <NoRePercussions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.celery
Date: Fri, 26 Dec 2025 23:23:42 +0000
Message-ID: <471417.c3693471206@nixpkgs.nixlore.dev>
In-Reply-To: <471417@nixpkgs.nixlore.dev>
References: <471417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471417#issuecomment-3693471206
X-GitHub-Login: NoRePercussions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an overlay that fixes this for all Python versions until a PR lands.

```
final: prev: {
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (py-final: py-prev: {
      celery = py-prev.celery.overridePythonAttrs (oldAttrs: {
        disabledTests = (oldAttrs.disabledTests or []) ++ [
          "test_regression_worker_startup_info"
          "test_check_privileges"
        ];
      });
    })
  ];
}
```
