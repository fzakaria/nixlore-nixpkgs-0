From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: Propagate qt6 when built withQt6
Date: Tue, 30 Jun 2026 00:28:44 +0000
Message-ID: <536748.c4838778754@nixpkgs.nixlore.dev>
In-Reply-To: <536748@nixpkgs.nixlore.dev>
References: <536748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536748#issuecomment-4838778754
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

qttools also propagates qtbase-setup-hook which affects downstream packages consuming VTK even when they do not use VTK’s Qt components.

qtbase-setup-hook requires the downstream package to either use the wrapQtAppsHook correctly or explicitly set dontWrapQtApps = true; otherwise the build can fail. In practice, this means downstream recipes may unexpectedly need to add dontWrapQtApps or wrapQtAppsHook only because they depend on vtkWithQt6.

vtk.tests.cmake-config was added to check CMake propagation dependencies. I agree that, from the CMake dependency perspective, qttools should be propagated. However, because propagating it also propagates the undesired qtbase-setup-hook, we explicitly keep qttools in buildInputs instead and add it only where it is actually needed.
