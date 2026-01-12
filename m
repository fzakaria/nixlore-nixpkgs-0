From: "DPDmancul" <DPDmancul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: karlyriceditor
Date: Mon, 12 Jan 2026 21:04:56 +0000
Message-ID: <479462.c3740482889@nixpkgs.nixlore.dev>
In-Reply-To: <479462@nixpkgs.nixlore.dev>
References: <479462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479462#issuecomment-3740482889
X-GitHub-Login: DPDmancul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

25.11 is also affected
```
❯ nix run github:NixOS/nixpkgs/25.11#karlyriceditor
error: Cannot build '/nix/store/1yxq0yr5yiwkyxyg9m1zx9ky44cschsc-karlyriceditor-4.1.2.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/n5bilfiv1kyg316z5hgaqjggfs9s55bc-karlyriceditor-4.1.2
       Last 25 log lines:
       > videogenerator.cpp:93:5: note: '<typeprefixerror>m_lastImageUpdate' declared here
       >    93 |     m_lastImageUpdate.start();
       >       |     ^~~~~~~~~~~~~~~~~
       > videogenerator.cpp:130:45: error: 'm_lastImageUpdate' is not captured
       >   130 |                                             m_lastImageUpdate.restart();
       >       |                                             ^~~~~~~~~~~~~~~~~
       > videogenerator.cpp:116:65: note: the lambda has no capture-default
       >   116 |                                     [this, widget, lyricrenderer] ( qint64 timing ) -> const QImage {
       >       |                                                                 ^
       > videogenerator.cpp:93:5: note: '<typeprefixerror>m_lastImageUpdate' declared here
       >    93 |     m_lastImageUpdate.start();
       >       |     ^~~~~~~~~~~~~~~~~
       > videogenerator.cpp: In member function 'void VideoGenerator::updateProgress()':
       > videogenerator.cpp:190:28: error: 'm_totalRenderTime' was not declared in this scope; did you mean 'm_totalTime'?
       >   190 |     unsigned int elapsed = m_totalRenderTime.elapsed() / 1000;
       >       |                            ^~~~~~~~~~~~~~~~~
       >       |                            m_totalTime
       > make[1]: *** [Makefile:1425: videogenerator.o] Error 1
       > make[1]: *** Waiting for unfinished jobs....
       > background.cpp: In member function 'virtual qint64 BackgroundVideo::doDraw(QImage&, qint64)':
       > background.cpp:109:55: warning: unused parameter 'timing' [-Wunused-parameter]
       >   109 | qint64 BackgroundVideo::doDraw( QImage& image, qint64 timing )
       >       |                                                ~~~~~~~^~~~~~
       > make[1]: Leaving directory '/build/source/src'
       > make: *** [Makefile:47: sub-src-make_first] Error 2
       For full logs, run:
         nix log /nix/store/1yxq0yr5yiwkyxyg9m1zx9ky44cschsc-karlyriceditor-4.1.2.drv
```
