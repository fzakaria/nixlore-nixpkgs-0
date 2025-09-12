From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.buildEnv: fix venv creation
Date: Fri, 12 Sep 2025 20:08:23 +0000
Message-ID: <442206.c3286689316@nixpkgs.nixlore.dev>
In-Reply-To: <442206@nixpkgs.nixlore.dev>
References: <442206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442206#issuecomment-3286689316
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages (namely xonsh) really need the python-env's wrapper behavior (i.e. adding python-env's sitePackages to sys.path) independent of dontWrapPythonProgram and sys.argv[0].
So we need to keep sitecustomize.py and NIX_PYTHONPATH for wrapping those pythonProgram in python-env unconditionaly.
