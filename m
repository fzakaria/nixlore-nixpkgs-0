From: "chrisheib" <chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygls: 1.3.1 -> 2.0.0a6
Date: Tue, 26 Aug 2025 09:59:50 +0000
Message-ID: <436353.c3223489535@nixpkgs.nixlore.dev>
In-Reply-To: <436353@nixpkgs.nixlore.dev>
References: <436353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436353#issuecomment-3223489535
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am currently getting this error on latest unstable. Is this related?
```

error: builder for '/nix/store/190x4wr2qyzhbq7nx9q5rkkd96nvm8s1-python3.13-pygls-1.3.1.drv' failed with exit code 4;
       last 25 log lines:
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Check whether the following modules can be imported: pygls
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > pytest flags: -m pytest
       > ImportError while loading conftest '/build/source/tests/conftest.py'.
       > tests/conftest.py:27: in <module>
       >     from pygls.workspace import Workspace
       > pygls/workspace/__init__.py:6: in <module>
       >     from .workspace import Workspace
       > pygls/workspace/workspace.py:32: in <module>
       >     from pygls.workspace.text_document import TextDocument
       > pygls/workspace/text_document.py:37: in <module>
       >     class TextDocument(object):
       > pygls/workspace/text_document.py:76: in TextDocument
       >     self, change: types.TextDocumentContentChangeEvent_Type1
       >                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > E   AttributeError: module 'lsprotocol.types' has no attribute 'TextDocumentContentChangeEvent_Type1'
       For full logs, run:
         nix log /nix/store/190x4wr2qyzhbq7nx9q5rkkd96nvm8s1-python3.13-pygls-1.3.1.drv
error: 1 dependencies of derivation '/nix/store/dl2m8i0d1bv611j42mi8lz6i7xr2cfdw-python3.13-jedi-language-server-0.45.1.drv' failed to build
reload-container> building '/nix/store/hchjnb82frfxq70wifamcpm309rrcmbz-reload-container.drv'
error: 1 dependencies of derivation '/nix/store/ynn1afwclv299hprg5zswcqxzpaskm1s-vscode-extension-ms-python-python-2025.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l9aq4ql7klw5jfxzvdsj4257kyl61lm5-vscode-extensions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/18v1984nj7hb592rbaih43q9kj0m294m-vscode-with-extensions-1.103.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z6ihqhk238c2h1751m37gn4hv4py5b8a-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0m4cz5kks15sqsnj5b3d3s6l0lckcm80-nixos-system-nixos-25.11pre851350.3b9f00d7a7bf.drv' failed to build
```
