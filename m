From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gridtracker2: map fails to render when using Electron versions > 39
Date: Wed, 22 Jul 2026 16:17:56 +0000
Message-ID: <543656.c5048627953@nixpkgs.nixlore.dev>
In-Reply-To: <543656@nixpkgs.nixlore.dev>
References: <543656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543656#issuecomment-5048627953
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This comment is written with assistted by ChatGPT 5.6 Sol

After investigating further, I need to correct my previous comment. Upstream still using Electron 35 is a separate maintenance and security concern, but it does not by itself explain this failure. I have also tested GridTracker2 with Electron 41 on my own machine, where the map renders correctly. Therefore, this is not an unconditional incompatibility with Electron versions greater than 39.

FYR: I'm using Radxa Q8B(SC8280XP), also an aarch64 SBC.

The reported `readPixel` exception appears to be a secondary symptom. The offset in the bundled OpenLayers 10.1.0 file corresponds to [`WebGLPointsLayerRenderer.forEachFeatureAtCoordinate()`](https://github.com/openlayers/openlayers/blob/v10.1.0/src/ol/renderer/webgl/PointsLayer.js#L600-L620), which calls `this.hitRenderTarget_.readPixel(...)`. That render target is only created after the WebGL helper has been initialized successfully ([lines 360–368](https://github.com/openlayers/openlayers/blob/v10.1.0/src/ol/renderer/webgl/PointsLayer.js#L357-L368)). OpenLayers returns `null` when it cannot create any WebGL context ([`getContext()`](https://github.com/openlayers/openlayers/blob/v10.1.0/src/ol/webgl.js#L86-L112)); helper initialization then cannot proceed to create the hit-detection target ([helper initialization](https://github.com/openlayers/openlayers/blob/v10.1.0/src/ol/webgl/Helper.js#L340-L366)). Moving the pointer subsequently invokes hit detection and produces the visible `readPixel` error, but that is not the original rendering failure.

The most likely explanation is therefore that Electron could not obtain a usable hardware-backed WebGL context on the two affected systems. This is currently an inference, not something proven by the log included in the report, but it explains all the observations:

* The affected systems are a VM and a Raspberry Pi, both of which can end up without usable Chromium GPU acceleration depending on their virtual GPU or Mesa configuration.
* [Electron 39.8.10 uses Chromium 142](https://releases.electronjs.org/release/v39.8.10), while [Electron 40 uses Chromium 144](https://releases.electronjs.org/release/v40.0.0) and [Electron 41.9.1 uses Chromium 146](https://releases.electronjs.org/release/v41.9.1).
* Chromium deprecated automatic software WebGL fallback through SwiftShader because of the security risk of JIT-compiled shader code in the GPU process. When hardware WebGL is unavailable, context creation now fails unless SwiftShader is explicitly enabled. This behavior and the opt-in flag are documented in the [Chromium SwiftShader documentation](https://chromium.googlesource.com/chromium/src/+/main/docs/gpu/swiftshader.md#automatic-swiftshader-webgl-fallback-is-deprecated). The Chromium rollout discussion also notes that the server-side rollout configuration would no longer be required after milestone 144 ([discussion](https://groups.google.com/a/chromium.org/g/blink-dev/c/yhFguWS_3pM/m/YUEOoPeUAAAJ)).
* This explains why Electron 39 can work through the old software fallback, why Electron 41 works on a machine with functional hardware WebGL, and why newer Electron versions fail specifically on the reported systems.

Could you please test the following on one of the affected systems?

```console
gridtracker2 \
  --use-gl=angle \
  --use-angle=swiftshader-webgl \
  --enable-unsafe-swiftshader
```
