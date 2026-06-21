From: "daef" <daef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Meshlab: Fails to launch with error "GLEW initialization failed: Missing GL version"
Date: Sun, 21 Jun 2026 13:42:04 +0000
Message-ID: <531470.c4762164675@nixpkgs.nixlore.dev>
In-Reply-To: <531470@nixpkgs.nixlore.dev>
References: <531470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531470#issuecomment-4762164675
X-GitHub-Login: daef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works for me:
```
  # TODO: revert once nixpkgs glew 2.3.1 stops shipping EGL-only or upstream
  # meshlab adopts a context-creation path that survives glew built with
  # -DGLEW_EGL=ON. Symptom: meshlab pops "GLEW initialization failed: Missing
  # GL version" because Qt creates a GLX context but glew was compiled
  # EGL-only (no glXGetProcAddress dispatch table) -> glewInit can't read
  # GL_VERSION. Pre-May-31 nixpkgs glew 2.2.0 carried Arch's egl+glx
  # coexistence patch; 2.3.1 dropped patches and switched to -DGLEW_EGL=ON,
  # which silently broke this class of GLX-context apps on NVIDIA.
  meshlab = super.meshlab.override {
    glew = super.glew.override { enableEGL = false; };
  };
```
