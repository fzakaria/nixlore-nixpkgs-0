From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFD: `dontWrapPythonPrograms = true` for `buildPythonPackage` but not `buildPythonApplication` by default?
Date: Tue, 16 Sep 2025 01:45:23 +0000
Message-ID: <435069.c3294545874@nixpkgs.nixlore.dev>
In-Reply-To: <435069@nixpkgs.nixlore.dev>
References: <435069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435069#issuecomment-3294545874
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess there are only a few pythonPackages need WrapPythonPrograms. python3Packages.build been one of them as we call {python3Packages.build}/bin/pyproject-build direclty in pypaBuildHook without having {python3Packages.build} in PYTHONPATH.
PythonApplication converted from pythonPackage will need WrapPythonPrograms.
