From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-runtime-inmem-open: init at 0.1.0
Date: Sat, 02 Aug 2025 18:41:01 +0000
Message-ID: <430387.r3081186693@nixpkgs.nixlore.dev>
In-Reply-To: <430387@nixpkgs.nixlore.dev>
References: <430387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430387#pullrequestreview-3081186693
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Below should work. You also need to add yourself as a maintainer. The file also needs to be in `pkgs/development/python-modules/langgraph-runtime-inmem-open/default.nix` instead of where you had it originally.

But I have more thoughts.

I cannot recommend that this package be added to Nixpkgs. Your original PR is obviously the result of generative AI. 

If you are unwilling to take the time to learn how to package a simple python library, I cannot recommend that you become a maintainer in Nixpkgs. I find it unlikely that you keep the package up to date and fix it when it breaks if you do not learn the fundamentals of Nix or Nixpkgs. AI use is no substitute for real understanding. 

Additionally, this library has 0 stars on GitHub. It will likely not be used by anyone. Given that you used AI on this PR, the python library is probably the result of at least some AI use as well. While that is not generally a disqualifier, it raises concerns about the consistency of of future development.

Finally, the fact that you requested someone else supply the hash indicates that you probably don't even have Nix on your system, meaning the only user, you, would never use this.

Essentially, every package in Nixpkgs creates a higher maintenance burden for active contributors, maintainers, and committers. Unmaintained upstream libraries can be very hard to maintain in Nixpkgs. Its simply not worth the effort for us as a whole, usually. 

The correct derivation is below, if you wish to use it in your repo or learn from it.

If you wish to learn more, https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md and https://nix.dev are good places to start.

I will be closing this PR.

Thank you for your contribution and interest in Nixpkgs.
```
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  langgraph,
  pydantic,
  pytestCheckHook,
  pytest-cov-stub,
  pytest-asyncio,
}:

buildPythonPackage rec {
  pname = "langgraph-runtime-inmem-open";
  version = "0.1.0";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "AbdulmalikDS";
    repo = "langgraph-runtime-inmem-open";
    tag = "v${version}";
    hash = "sha256-UhMdRWB//O//nL65mAWOqFVss6Qdjsj/Pkn1rB6NmMM=";
  };

  build-system = [ setuptools ];

  dependencies = [
    langgraph
    pydantic
  ];

  nativeCheckInputs = [
    pytestCheckHook
    pytest-cov-stub
    pytest-asyncio
  ];

  pythonImportsCheck = [ "langgraph_runtime_inmem_open" ];

  meta = {
    description = "Open-source alternative to langgraph-runtime-inmem";
    homepage = "https://github.com/AbdulmalikDS/langgraph-runtime-inmem-open";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ ];
    platforms = lib.platforms.unix;
  };
}
```
