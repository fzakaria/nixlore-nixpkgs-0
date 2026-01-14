From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stremio-linux-shell: init at 1.0.0-beta.13
Date: Wed, 14 Jan 2026 19:54:11 +0000
Message-ID: <468728.c3751395825@nixpkgs.nixlore.dev>
In-Reply-To: <468728@nixpkgs.nixlore.dev>
References: <468728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468728#issuecomment-3751395825
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thunze
https://github.com/NixOS/nixpkgs/commit/e7fb8c7d8e7516a51f135e10cbe655c22fb707dd
is an improvement.
Stremio started up correctly. Now I have another issue in this version of stremio that did not exist in the nixpkgs version ( https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/st/stremio/package.nix ) (before the switch to cef-binary ). I cannot log into Facebook via Stremio. I click on "continue with facebook" and then it keeps displaying "authenticating". Here is the new log output:
```

⋉ RUST_BACKTRACE=full stremio
2026-01-14T19:46:16.546929Z  INFO winit::platform_impl::linux::x11::window: Guessed window scale factor: 2
(node:22242) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
(Use `node --trace-deprecation ...` to show where the warning was created)
(node:22242) [DEP0169] DeprecationWarning: `url.parse()` behavior is not standardized and prone to errors that have security implications. Use the WHATWG URL API instead. CVEs are not issued for `url.parse()` vulnerabilities.
(node:22242) [DEP0060] DeprecationWarning: The `util._extend` API is deprecated. Please use Object.assign() instead.
(node:22242) [DEP0176] DeprecationWarning: fs.X_OK is deprecated, use fs.constants.X_OK instead
(node:22242) [DEP0040] DeprecationWarning: The `punycode` module is deprecated. Please use a userland alternative instead.
Failed to convert IpcEvent to IpcMessageRequest: Unknown method
(node:22242) [DEP0044] DeprecationWarning: The `util.isArray` API is deprecated. Please use `Array.isArray()` instead.
Error: stream ended
    at Socket.onFinished (/nix/store/4hm2gpaq5m36a7wbdg418j7qh3r14wa8-stremio-linux-shell-1.0.0-beta.13/bin/server.js:81013:145)
    at AsyncResource.runInAsyncScope (node:async_hooks:214:14)
    at Socket.<anonymous> (node:internal/streams/end-of-stream:61:21)
    at Socket.<anonymous> (node:internal/util:585:20)
    at Socket.onfinish (node:internal/streams/end-of-stream:125:16)
    at Socket.emit (node:events:508:28)
    at Socket.emit (node:domain:489:12)
    at finish (node:internal/streams/writable:953:10)
    at process.processTicksAndRejections (node:internal/process/task_queues:89:21)
Error: stream ended
    at Socket.onFinished (/nix/store/4hm2gpaq5m36a7wbdg418j7qh3r14wa8-stremio-linux-shell-1.0.0-beta.13/bin/server.js:81013:145)
    at AsyncResource.runInAsyncScope (node:async_hooks:214:14)
    at Socket.<anonymous> (node:internal/streams/end-of-stream:61:21)
    at Socket.<anonymous> (node:internal/util:585:20)
    at Socket.onfinish (node:internal/streams/end-of-stream:125:16)
    at Socket.emit (node:events:508:28)
    at Socket.emit (node:domain:489:12)
    at finish (node:internal/streams/writable:953:10)
    at process.processTicksAndRejections (node:internal/process/task_queues:89:21)
[22240:22294:0114/204619.045260:ERROR:google_apis/gcm/engine/registration_request.cc:291] Registration response error message: DEPRECATED_ENDPOINT
[22240:22294:0114/204645.535479:ERROR:google_apis/gcm/engine/registration_request.cc:291] Registration response error message: QUOTA_EXCEEDED
Warning: Couldn't get proc vkCmdBeginDebugUtilsLabelEXT
    at LoadInstanceProcs (../../third_party/dawn/src/dawn/native/vulkan/VulkanFunctions.cpp:142)

[23076:23076:0114/204916.890407:ERROR:services/on_device_model/ml/gpu_blocklist.cc:120] Unable to get gpu adapter
[22240:22289:0114/204916.890494:ERROR:services/on_device_model/public/cpp/service_client.cc:36] Unexpected on_device_model service disconnect: The device's GPU is not supported.

```
