From: "lucc" <lucc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: afew: pkg_resource not found at run time
Date: Mon, 13 Jul 2026 07:17:04 +0000
Message-ID: <541332.c4955412938@nixpkgs.nixlore.dev>
In-Reply-To: <541332@nixpkgs.nixlore.dev>
References: <541332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541332#issuecomment-4955412938
X-GitHub-Login: lucc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just saw that the build logs of afew have  a relevant warning:
~~~
afew/filters/__init__.py:8
  /build/afew-3.0.1/afew/filters/__init__.py:8: DeprecationWarning: glob.glob1 is deprecated and will be removed in Python 3.15. Use glob.glob and pass a directory to its root_dir argument instead.
    for filename in glob.glob1(os.path.dirname(__file__), '*.py')

afew/tests/test_settings.py::TestFilterRegistry::test_add_FilterRegistry
  /build/afew-3.0.1/afew/FilterRegistry.py:4: UserWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html. The pkg_resources package is slated for removal as early as 2025-11-30. Refrain from using this package or pin to Setuptools<81.
    import pkg_resources

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
~~~
