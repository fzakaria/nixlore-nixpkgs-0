From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-embed-video: init at 1.4.10
Date: Thu, 15 Oct 2026 08:11:02 +0000
Message-ID: <574056.r5530041569@nixpkgs.nixlore.dev>
In-Reply-To: <574056@nixpkgs.nixlore.dev>
References: <574056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574056#pullrequestreview-5530041569
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The source should be fetched from the git repository (GitHub in this case), when possible.

`format = "setuptools";` is deprecated afaik.

Some of the build inputs are not required, there are build time and runtime inputs mixed in nativeBuildInputs.

Also, the python builder has a few specialisations for input dependencies which should be used.

I came up with this using nix-init and a few manual modifications:

```nix
{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,
  setuptools-scm,
  readme,
  requests,
  django,
  nix-update-script,
}:

buildPythonPackage (finalAttrs: {
  pname = "django-embed-video";
  version = "1.4.11";
  pyproject = true;
  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "jazzband";
    repo = "django-embed-video";
    tag = finalAttrs.version;
    hash = "sha256-aftT558x/ffbfotzPfmG2ByDBlvV4m36XD7WMzRIBXw=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  dependencies = [
    readme
    django
    requests
  ];

  pythonImportsCheck = [ "embed_video" ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Django app for easy embedding YouTube and Vimeo videos and music from SoundCloud";
    homepage = "https://github.com/jazzband/django-embed-video";
    changelog = "https://github.com/jazzband/django-embed-video/blob/${finalAttrs.src.rev}/CHANGES.rst";
    license = lib.licenses.mit;
    maintainers = with lib.maintainers; [ grindhold ];
  };
})
```
