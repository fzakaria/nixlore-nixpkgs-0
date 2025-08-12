From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ledger-live-desktop: NIXOS_OZONE_WL prevents app from properly starting
Date: Tue, 12 Aug 2025 17:56:40 +0000
Message-ID: <433150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433150
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When NIXOS_OZONE_WL is set Ledger will start, but not properly. It will spawn a invisible wayland window with the Wayland icon, but this window does never display the actual app. See the screenshot below.

### Steps to reproduce

1. Set NIXOS_OZONE_WL
2. Start Ledger
3. See unusable window
4. Stop Ledger
5. unset NIXOS_OZONE_WL
6. Start Ledger again and see it work without issues

### Expected behaviour

A proper window should appear and the app should work normally

### Screenshots

https://github.com/user-attachments/assets/4b0f29dd-d773-4e56-8784-da45aeaf836e

### Relevant log output
```console
Ledger Live 2.122.1
Ledger Live version: 2.122.1 { type: 'system-info' }
Logs console display setup (main process): {"everyLogs":false,"filters":[]}
[733870:0812/194418.866730:ERROR:angle_platform_impl.cc(44)] ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
ERR: ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
[733870:0812/194418.866784:ERROR:scoped_egl_image.cc(23)] Failed to create EGLImage: EGL_SUCCESS
[733870:0812/194418.866810:ERROR:native_pixmap_egl_binding.cc(113)] Unable to initialize binding from pixmap
[733870:0812/194418.866861:ERROR:ozone_image_backing.cc(331)] OzoneImageBacking::ProduceSkiaGanesh failed to create GL representation
[733870:0812/194418.866892:ERROR:shared_image_manager.cc(231)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: OzoneImageBacking
[733870:0812/194418.866942:ERROR:gpu_service_impl.cc(1164)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[733819:0812/194418.873751:ERROR:gpu_process_host.cc(1007)] GPU process exited unexpectedly: exit_code=8704
SENTRY REPORT {
  contexts: {
    trace: {
      trace_id: 'e880302488d54897b7d399e4333cee0e',
      span_id: '997bcf3d346bc7e3'
    },
    app: {
      app_start_time: '2025-08-12T17:44:18.376Z',
      app_memory: 301199360,
      free_memory: 9012318208,
      app_name: 'Ledger Live',
      app_version: '2.122.1',
      build_type: undefined,
      app_arch: 'x64'
    },
    browser: { name: 'Chrome' },
    chrome: { name: 'Chrome', type: 'runtime', version: '128.0.6613.84' },
    device: {
      boot_time: '2025-08-11T14:20:45.058Z',
      arch: 'x64',
      memory_size: 32745668608,
      free_memory: 9012318208,
      processor_count: 16,
      cpu_description: 'AMD Ryzen 7 7700X 8-Core Processor',
      processor_frequency: 5281,
      family: 'Desktop',
      screen_density: 1,
      screen_resolution: '2560x1440'
    },
    node: { name: 'Node', type: 'runtime', version: '20.16.0' },
    runtime: { name: 'Electron', version: '32.0.2' },
    os: { kernel_version: '6.12.41', name: 'Linux' },
    culture: { locale: 'en-US', timezone: 'CET' },
    cloud_resource: {}
  },
  environment: 'production',
  release: '2.122.1',
  tags: {
    'event.origin': 'electron',
    'event.environment': 'javascript',
    'event.process': 'GPU',
    git_commit: '67c066b',
    osType: 'Linux',
    osRelease: '6.12.41',
    process: '/nix/store/xspsq6lncqpicfacfvnxj75rbf6rfbr2-ledger-live-desktop-2.122.1-extracted/ledger-live-desktop'
  },
  event_id: '74324640733942d482e58a84978ba396',
  level: 'warning',
  message: "'GPU' process exited with 'abnormal-exit'",
  platform: 'node',
  timestamp: 1755020658.874,
  sdk: {
    integrations: [
      'SentryMinidump',      'ElectronBreadcrumbs',
      'ElectronNet',         'ElectronContext',
      'ChildProcess',        'NormalizePaths',
      'OnUncaughtException', 'PreloadInjection',
      'AdditionalContext',   'Screenshots',
      'InboundFilters',      'FunctionToString',
      'LinkedErrors',        'Console',
      'NodeFetch',           'OnUnhandledRejection',
      'ContextLines',        'LocalVariablesAsync',
      'Context',             'MainProcessSession'
    ]
  },
  user: { id: 'f57b9ecd-f81c-43e5-a2c8-799644e5f7ca' },
  breadcrumbs: [
    {
      timestamp: 1755020658.603,
      category: 'console',
      level: 'log',
      message: 'Ledger Live 2.122.1'
    },
    {
      timestamp: 1755020658.605,
      category: 'console',
      level: 'log',
      message: "Ledger Live version: 2.122.1 { type: 'system-info' }"
    },
    {
      timestamp: 1755020658.616,
      category: 'console',
      level: 'log',
      message: 'Logs console display setup (main process): {"everyLogs":false,"filters":[]}'
    },
    {
      timestamp: 1755020658.739,
      category: 'electron',
      message: 'app.will-finish-launching',
      type: 'ui'
    },
    {
      timestamp: 1755020658.742,
      category: 'electron',
      message: 'app.ready',
      type: 'ui'
    },
    {
      timestamp: 1755020658.754,
      category: 'electron',
      message: 'app.session-created',
      type: 'ui'
    },
    {
      timestamp: 1755020658.842,
      category: 'electron',
      message: 'app.web-contents-created',
      type: 'ui'
    },
    {
      timestamp: 1755020658.843,
      category: 'electron',
      message: 'app.browser-window-created',
      type: 'ui'
    },
    {
      timestamp: 1755020658.861,
      category: 'electron',
      message: 'app.gpu-info-update',
      type: 'ui'
    },
    {
      timestamp: 1755020658.873,
      category: 'electron',
      message: 'app.child-process-gone',
      type: 'ui'
    }
  ],
  sdkProcessingMetadata: {
    dynamicSamplingContext: {
      environment: 'production',
      release: '2.122.1',
      public_key: '5729b6ee405f416a8998ae4d43c87d58',
      trace_id: 'e880302488d54897b7d399e4333cee0e'
    }
  }
}
[733951:0812/194419.010756:ERROR:angle_platform_impl.cc(44)] ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
ERR: ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
[733951:0812/194419.010831:ERROR:scoped_egl_image.cc(23)] Failed to create EGLImage: EGL_SUCCESS
[733951:0812/194419.010906:ERROR:native_pixmap_egl_binding.cc(113)] Unable to initialize binding from pixmap
[733951:0812/194419.010956:ERROR:ozone_image_backing.cc(331)] OzoneImageBacking::ProduceSkiaGanesh failed to create GL representation
[733951:0812/194419.011015:ERROR:shared_image_manager.cc(231)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: OzoneImageBacking
[733951:0812/194419.011075:ERROR:gpu_service_impl.cc(1164)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[733819:0812/194419.017773:ERROR:gpu_process_host.cc(1007)] GPU process exited unexpectedly: exit_code=8704
SENTRY REPORT {
  contexts: {
    trace: {
      trace_id: 'e880302488d54897b7d399e4333cee0e',
      span_id: '997bcf3d346bc7e3'
    },
    app: {
      app_start_time: '2025-08-12T17:44:18.376Z',
      app_memory: 469630976,
      free_memory: 8908922880,
      app_name: 'Ledger Live',
      app_version: '2.122.1',
      build_type: undefined,
      app_arch: 'x64'
    },
    browser: { name: 'Chrome' },
    chrome: { name: 'Chrome', type: 'runtime', version: '128.0.6613.84' },
    device: {
      boot_time: '2025-08-11T14:20:45.058Z',
      arch: 'x64',
      memory_size: 32745668608,
      free_memory: 8908922880,
      processor_count: 16,
      cpu_description: 'AMD Ryzen 7 7700X 8-Core Processor',
      processor_frequency: 5281,
      family: 'Desktop',
      screen_density: 1,
      screen_resolution: '2560x1440'
    },
    node: { name: 'Node', type: 'runtime', version: '20.16.0' },
    runtime: { name: 'Electron', version: '32.0.2' },
    os: { kernel_version: '6.12.41', name: 'Linux' },
    culture: { locale: 'en-US', timezone: 'CET' },
    cloud_resource: {}
  },
  environment: 'production',
  release: '2.122.1',
  tags: {
    'event.origin': 'electron',
    'event.environment': 'javascript',
    'event.process': 'GPU',
    git_commit: '67c066b',
    osType: 'Linux',
    osRelease: '6.12.41',
    process: '/nix/store/xspsq6lncqpicfacfvnxj75rbf6rfbr2-ledger-live-desktop-2.122.1-extracted/ledger-live-desktop'
  },
  event_id: 'ce69dc1801a24b1aa909161c389fecdc',
  level: 'warning',
  message: "'GPU' process exited with 'abnormal-exit'",
  platform: 'node',
  timestamp: 1755020659.018,
  sdk: {
    integrations: [
      'SentryMinidump',      'ElectronBreadcrumbs',
      'ElectronNet',         'ElectronContext',
      'ChildProcess',        'NormalizePaths',
      'OnUncaughtException', 'PreloadInjection',
      'AdditionalContext',   'Screenshots',
      'InboundFilters',      'FunctionToString',
      'LinkedErrors',        'Console',
      'NodeFetch',           'OnUnhandledRejection',
      'ContextLines',        'LocalVariablesAsync',
      'Context',             'MainProcessSession'
    ]
  },
  user: { id: 'f57b9ecd-f81c-43e5-a2c8-799644e5f7ca' },
  breadcrumbs: [
    {
      timestamp: 1755020658.603,
      category: 'console',
      level: 'log',
      message: 'Ledger Live 2.122.1'
    },
    {
      timestamp: 1755020658.605,
      category: 'console',
      level: 'log',
      message: "Ledger Live version: 2.122.1 { type: 'system-info' }"
    },
    {
      timestamp: 1755020658.616,
      category: 'console',
      level: 'log',
      message: 'Logs console display setup (main process): {"everyLogs":false,"filters":[]}'
    },
    {
      timestamp: 1755020658.739,
      category: 'electron',
      message: 'app.will-finish-launching',
      type: 'ui'
    },
    {
      timestamp: 1755020658.742,
      category: 'electron',
      message: 'app.ready',
      type: 'ui'
    },
    {
      timestamp: 1755020658.754,
      category: 'electron',
      message: 'app.session-created',
      type: 'ui'
    },
    {
      timestamp: 1755020658.842,
      category: 'electron',
      message: 'app.web-contents-created',
      type: 'ui'
    },
    {
      timestamp: 1755020658.843,
      category: 'electron',
      message: 'app.browser-window-created',
      type: 'ui'
    },
    {
      timestamp: 1755020658.861,
      category: 'electron',
      message: 'app.gpu-info-update',
      type: 'ui'
    },
    {
      timestamp: 1755020658.873,
      category: 'electron',
      message: 'app.child-process-gone',
      type: 'ui'
    },
    {
      timestamp: 1755020658.875,
      type: 'process',
      category: 'child-process',
      message: "'GPU' process exited with 'abnormal-exit'",
      level: 'warning',
      data: [Object]
    },
    {
      timestamp: 1755020658.877,
      category: 'console',
      level: 'log',
      message: 'SENTRY REPORT {\n' +
        '  contexts: {\n' +
        '    trace: {\n' +
        "      trace_id: 'e880302488d54897b7d399e4333cee0e',\n" +
        "      span_id: '997bcf3d346bc7e3'\n" +
        '    },\n' +
        '    app: {\n' +
        "      app_start_time: '2025-08-12T17:44:18.376Z',\n" +
        '      app_memory: 301199360,\n' +
        '      free_memory: 9012318208,\n' +
        "      app_name: 'Ledger Live',\n" +
        "      app_version: '2.122.1',\n" +
        '      build_type: undefined,\n' +
        "      app_arch: 'x64'\n" +
        '    },\n' +
        "    browser: { name: 'Chrome' },\n" +
        "    chrome: { name: 'Chrome', type: 'runtime', version: '128.0.6613.84' },\n" +
        '    device: {\n' +
        "      boot_time: '2025-08-11T14:20:45.058Z',\n" +
        "      arch: 'x64',\n" +
        '      memory_size: 32745668608,\n' +
        '      free_memory: 9012318208,\n' +
        '      processor_count: 16,\n' +
        "      cpu_description: 'AMD Ryzen 7 7700X 8-Core Processor',\n" +
        '      processor_frequency: 5281,\n' +
        "      family: 'Desktop',\n" +
        '      screen_density: 1,\n' +
        "      screen_resolution: '2560x1440'\n" +
        '    },\n' +
        "    node: { name: 'Node', type: 'runtime', version: '20.16.0' },\n" +
        "    runtime: { name: 'Electron', version: '32.0.2' },\n" +
        "    os: { kernel_version: '6.12.41', name: 'Linux' },\n" +
        "    culture: { locale: 'en-US', timezone: 'CET' },\n" +
        '    cloud_resource: {}\n' +
        '  },\n' +
        "  environment: 'production',\n" +
        "  release: '2.122.1',\n" +
        '  tags: {\n' +
        "    'event.origin': 'electron',\n" +
        "    'event.environment': 'javascript',\n" +
        "    'event.process': 'GPU',\n" +
        "    git_commit: '67c066b',\n" +
        "    osType: 'Linux',\n" +
        "    osRelease: '6.12.41',\n" +
        "    process: '/nix/store/xspsq6lncqpicfacfvnxj75rbf6rfbr2-ledger-live-desktop-2.122.1-extracted/ledger-live-desktop'\n" +
        '  },\n' +
        "  event_id: '74324640733942d482e58a84978ba396',\n" +
        "  level: 'warning',\n" +
        `  message: "'GPU' process exited with 'abnormal-exit'",\n` +
        "  platform: 'node',\n" +
        '  timestamp: 1755020658.874,\n' +
        '  sdk: {\n' +
        '    integrations: [\n' +
        "      'SentryMinidump',      'ElectronBreadcrumbs',\n" +
        "      'ElectronNet',         'ElectronContext',\n" +
        "      'ChildProcess',        'NormalizePaths',\n" +
        "      'OnUncaughtException', 'PreloadInjection',\n" +
        "      'AdditionalContext',   'Screenshots',\n" +
        "      'InboundFilters',      'FunctionToString',\n" +
        "      'LinkedErrors',        'Console',\n" +
        "      'NodeFetch',           'OnUnhandledRejection',\n" +
        "      'ContextLines',        'LocalVariablesAsync',\n" +
        "      'Context',             'MainProcessSession'\n" +
        '    ]\n' +
        '  },\n' +
        "  user: { id: 'f57b9ecd-f81c-43e5-a2c8-799644e5f7ca' },\n" +
        '  breadcrumbs: [\n' +
        '    {\n' +
        '      timestamp: 1755020658.603,\n' +
        "      category: 'console',\n" +
        "      level: 'log',\n" +
        "      message: 'Ledger Live 2.122.1'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.605,\n' +
        "      category: 'console',\n" +
        "      level: 'log',\n" +
        `      message: "Ledger Live version: 2.122.1 { type: 'system-info' }"\n` +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.616,\n' +
        "      category: 'console',\n" +
        "      level: 'log',\n" +
        `      message: 'Logs console display setup (main process): {"everyLogs":false,"filters":[]}'\n` +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.739,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.will-finish-launching',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.742,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.ready',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.754,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.session-created',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.842,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.web-contents-created',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.843,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.browser-window-created',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.861,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.gpu-info-update',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.873,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.child-process-gone',\n" +
        "      type: 'ui'\n" +
        '    }\n' +
        '  ],\n' +
        '  sdkProcessingMetadata: {\n' +
        '    dynamicSamplingContext: {\n' +
        "      environment: 'production',\n" +
        "      release: '2.122.1',\n" +
        "      public_key: '5729b6ee405f416a8998ae4d43c87d58',\n" +
        "      trace_id: 'e880302488d54897b7d399e4333cee0e'\n" +
        '    }\n' +
        '  }\n' +
        '}'
    },
    {
      timestamp: 1755020659.004,
      category: 'electron',
      message: 'app.gpu-info-update',
      type: 'ui'
    },
    {
      timestamp: 1755020659.017,
      category: 'electron',
      message: 'app.child-process-gone',
      type: 'ui'
    }
  ],
  sdkProcessingMetadata: {
    dynamicSamplingContext: {
      environment: 'production',
      release: '2.122.1',
      public_key: '5729b6ee405f416a8998ae4d43c87d58',
      trace_id: 'e880302488d54897b7d399e4333cee0e'
    }
  }
}
[734017:0812/194419.200901:ERROR:angle_platform_impl.cc(44)] ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
ERR: ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
[734017:0812/194419.200988:ERROR:scoped_egl_image.cc(23)] Failed to create EGLImage: EGL_SUCCESS
[734017:0812/194419.201026:ERROR:native_pixmap_egl_binding.cc(113)] Unable to initialize binding from pixmap
[734017:0812/194419.201069:ERROR:ozone_image_backing.cc(331)] OzoneImageBacking::ProduceSkiaGanesh failed to create GL representation
[734017:0812/194419.201104:ERROR:shared_image_manager.cc(231)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: OzoneImageBacking
[734017:0812/194419.201175:ERROR:gpu_service_impl.cc(1164)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[733819:0812/194419.211600:ERROR:gpu_process_host.cc(1007)] GPU process exited unexpectedly: exit_code=8704
SENTRY REPORT {
  contexts: {
    trace: {
      trace_id: 'e880302488d54897b7d399e4333cee0e',
      span_id: '997bcf3d346bc7e3'
    },
    app: {
      app_start_time: '2025-08-12T17:44:18.376Z',
      app_memory: 486928384,
      free_memory: 8933928960,
      app_name: 'Ledger Live',
      app_version: '2.122.1',
      build_type: undefined,
      app_arch: 'x64'
    },
    browser: { name: 'Chrome' },
    chrome: { name: 'Chrome', type: 'runtime', version: '128.0.6613.84' },
    device: {
      boot_time: '2025-08-11T14:20:45.058Z',
      arch: 'x64',
      memory_size: 32745668608,
      free_memory: 8933928960,
      processor_count: 16,
      cpu_description: 'AMD Ryzen 7 7700X 8-Core Processor',
      processor_frequency: 5281,
      family: 'Desktop',
      screen_density: 1,
      screen_resolution: '2560x1440'
    },
    node: { name: 'Node', type: 'runtime', version: '20.16.0' },
    runtime: { name: 'Electron', version: '32.0.2' },
    os: { kernel_version: '6.12.41', name: 'Linux' },
    culture: { locale: 'en-US', timezone: 'CET' },
    cloud_resource: {}
  },
  environment: 'production',
  release: '2.122.1',
  tags: {
    'event.origin': 'electron',
    'event.environment': 'javascript',
    'event.process': 'GPU',
    git_commit: '67c066b',
    osType: 'Linux',
    osRelease: '6.12.41',
    process: '/nix/store/xspsq6lncqpicfacfvnxj75rbf6rfbr2-ledger-live-desktop-2.122.1-extracted/ledger-live-desktop'
  },
  event_id: '451a9d4d516a400f916d030d777d9319',
  level: 'warning',
  message: "'GPU' process exited with 'abnormal-exit'",
  platform: 'node',
  timestamp: 1755020659.212,
  sdk: {
    integrations: [
      'SentryMinidump',      'ElectronBreadcrumbs',
      'ElectronNet',         'ElectronContext',
      'ChildProcess',        'NormalizePaths',
      'OnUncaughtException', 'PreloadInjection',
      'AdditionalContext',   'Screenshots',
      'InboundFilters',      'FunctionToString',
      'LinkedErrors',        'Console',
      'NodeFetch',           'OnUnhandledRejection',
      'ContextLines',        'LocalVariablesAsync',
      'Context',             'MainProcessSession'
    ]
  },
  user: { id: 'f57b9ecd-f81c-43e5-a2c8-799644e5f7ca' },
  breadcrumbs: [
    {
      timestamp: 1755020658.603,
      category: 'console',
      level: 'log',
      message: 'Ledger Live 2.122.1'
    },
    {
      timestamp: 1755020658.605,
      category: 'console',
      level: 'log',
      message: "Ledger Live version: 2.122.1 { type: 'system-info' }"
    },
    {
      timestamp: 1755020658.616,
      category: 'console',
      level: 'log',
      message: 'Logs console display setup (main process): {"everyLogs":false,"filters":[]}'
    },
    {
      timestamp: 1755020658.739,
      category: 'electron',
      message: 'app.will-finish-launching',
      type: 'ui'
    },
    {
      timestamp: 1755020658.742,
      category: 'electron',
      message: 'app.ready',
      type: 'ui'
    },
    {
      timestamp: 1755020658.754,
      category: 'electron',
      message: 'app.session-created',
      type: 'ui'
    },
    {
      timestamp: 1755020658.842,
      category: 'electron',
      message: 'app.web-contents-created',
      type: 'ui'
    },
    {
      timestamp: 1755020658.843,
      category: 'electron',
      message: 'app.browser-window-created',
      type: 'ui'
    },
    {
      timestamp: 1755020658.861,
      category: 'electron',
      message: 'app.gpu-info-update',
      type: 'ui'
    },
    {
      timestamp: 1755020658.873,
      category: 'electron',
      message: 'app.child-process-gone',
      type: 'ui'
    },
    {
      timestamp: 1755020658.875,
      type: 'process',
      category: 'child-process',
      message: "'GPU' process exited with 'abnormal-exit'",
      level: 'warning',
      data: [Object]
    },
    {
      timestamp: 1755020658.877,
      category: 'console',
      level: 'log',
      message: 'SENTRY REPORT {\n' +
        '  contexts: {\n' +
        '    trace: {\n' +
        "      trace_id: 'e880302488d54897b7d399e4333cee0e',\n" +
        "      span_id: '997bcf3d346bc7e3'\n" +
        '    },\n' +
        '    app: {\n' +
        "      app_start_time: '2025-08-12T17:44:18.376Z',\n" +
        '      app_memory: 301199360,\n' +
        '      free_memory: 9012318208,\n' +
        "      app_name: 'Ledger Live',\n" +
        "      app_version: '2.122.1',\n" +
        '      build_type: undefined,\n' +
        "      app_arch: 'x64'\n" +
        '    },\n' +
        "    browser: { name: 'Chrome' },\n" +
        "    chrome: { name: 'Chrome', type: 'runtime', version: '128.0.6613.84' },\n" +
        '    device: {\n' +
        "      boot_time: '2025-08-11T14:20:45.058Z',\n" +
        "      arch: 'x64',\n" +
        '      memory_size: 32745668608,\n' +
        '      free_memory: 9012318208,\n' +
        '      processor_count: 16,\n' +
        "      cpu_description: 'AMD Ryzen 7 7700X 8-Core Processor',\n" +
        '      processor_frequency: 5281,\n' +
        "      family: 'Desktop',\n" +
        '      screen_density: 1,\n' +
        "      screen_resolution: '2560x1440'\n" +
        '    },\n' +
        "    node: { name: 'Node', type: 'runtime', version: '20.16.0' },\n" +
        "    runtime: { name: 'Electron', version: '32.0.2' },\n" +
        "    os: { kernel_version: '6.12.41', name: 'Linux' },\n" +
        "    culture: { locale: 'en-US', timezone: 'CET' },\n" +
        '    cloud_resource: {}\n' +
        '  },\n' +
        "  environment: 'production',\n" +
        "  release: '2.122.1',\n" +
        '  tags: {\n' +
        "    'event.origin': 'electron',\n" +
        "    'event.environment': 'javascript',\n" +
        "    'event.process': 'GPU',\n" +
        "    git_commit: '67c066b',\n" +
        "    osType: 'Linux',\n" +
        "    osRelease: '6.12.41',\n" +
        "    process: '/nix/store/xspsq6lncqpicfacfvnxj75rbf6rfbr2-ledger-live-desktop-2.122.1-extracted/ledger-live-desktop'\n" +
        '  },\n' +
        "  event_id: '74324640733942d482e58a84978ba396',\n" +
        "  level: 'warning',\n" +
        `  message: "'GPU' process exited with 'abnormal-exit'",\n` +
        "  platform: 'node',\n" +
        '  timestamp: 1755020658.874,\n' +
        '  sdk: {\n' +
        '    integrations: [\n' +
        "      'SentryMinidump',      'ElectronBreadcrumbs',\n" +
        "      'ElectronNet',         'ElectronContext',\n" +
        "      'ChildProcess',        'NormalizePaths',\n" +
        "      'OnUncaughtException', 'PreloadInjection',\n" +
        "      'AdditionalContext',   'Screenshots',\n" +
        "      'InboundFilters',      'FunctionToString',\n" +
        "      'LinkedErrors',        'Console',\n" +
        "      'NodeFetch',           'OnUnhandledRejection',\n" +
        "      'ContextLines',        'LocalVariablesAsync',\n" +
        "      'Context',             'MainProcessSession'\n" +
        '    ]\n' +
        '  },\n' +
        "  user: { id: 'f57b9ecd-f81c-43e5-a2c8-799644e5f7ca' },\n" +
        '  breadcrumbs: [\n' +
        '    {\n' +
        '      timestamp: 1755020658.603,\n' +
        "      category: 'console',\n" +
        "      level: 'log',\n" +
        "      message: 'Ledger Live 2.122.1'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.605,\n' +
        "      category: 'console',\n" +
        "      level: 'log',\n" +
        `      message: "Ledger Live version: 2.122.1 { type: 'system-info' }"\n` +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.616,\n' +
        "      category: 'console',\n" +
        "      level: 'log',\n" +
        `      message: 'Logs console display setup (main process): {"everyLogs":false,"filters":[]}'\n` +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.739,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.will-finish-launching',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.742,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.ready',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.754,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.session-created',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.842,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.web-contents-created',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.843,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.browser-window-created',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.861,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.gpu-info-update',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.873,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.child-process-gone',\n" +
        "      type: 'ui'\n" +
        '    }\n' +
        '  ],\n' +
        '  sdkProcessingMetadata: {\n' +
        '    dynamicSamplingContext: {\n' +
        "      environment: 'production',\n" +
        "      release: '2.122.1',\n" +
        "      public_key: '5729b6ee405f416a8998ae4d43c87d58',\n" +
        "      trace_id: 'e880302488d54897b7d399e4333cee0e'\n" +
        '    }\n' +
        '  }\n' +
        '}'
    },
    {
      timestamp: 1755020659.004,
      category: 'electron',
      message: 'app.gpu-info-update',
      type: 'ui'
    },
    {
      timestamp: 1755020659.017,
      category: 'electron',
      message: 'app.child-process-gone',
      type: 'ui'
    },
    {
      timestamp: 1755020659.018,
      type: 'process',
      category: 'child-process',
      message: "'GPU' process exited with 'abnormal-exit'",
      level: 'warning',
      data: [Object]
    },
    {
      timestamp: 1755020659.019,
      category: 'console',
      level: 'log',
      message: 'SENTRY REPORT {\n' +
        '  contexts: {\n' +
        '    trace: {\n' +
        "      trace_id: 'e880302488d54897b7d399e4333cee0e',\n" +
        "      span_id: '997bcf3d346bc7e3'\n" +
        '    },\n' +
        '    app: {\n' +
        "      app_start_time: '2025-08-12T17:44:18.376Z',\n" +
        '      app_memory: 469630976,\n' +
        '      free_memory: 8908922880,\n' +
        "      app_name: 'Ledger Live',\n" +
        "      app_version: '2.122.1',\n" +
        '      build_type: undefined,\n' +
        "      app_arch: 'x64'\n" +
        '    },\n' +
        "    browser: { name: 'Chrome' },\n" +
        "    chrome: { name: 'Chrome', type: 'runtime', version: '128.0.6613.84' },\n" +
        '    device: {\n' +
        "      boot_time: '2025-08-11T14:20:45.058Z',\n" +
        "      arch: 'x64',\n" +
        '      memory_size: 32745668608,\n' +
        '      free_memory: 8908922880,\n' +
        '      processor_count: 16,\n' +
        "      cpu_description: 'AMD Ryzen 7 7700X 8-Core Processor',\n" +
        '      processor_frequency: 5281,\n' +
        "      family: 'Desktop',\n" +
        '      screen_density: 1,\n' +
        "      screen_resolution: '2560x1440'\n" +
        '    },\n' +
        "    node: { name: 'Node', type: 'runtime', version: '20.16.0' },\n" +
        "    runtime: { name: 'Electron', version: '32.0.2' },\n" +
        "    os: { kernel_version: '6.12.41', name: 'Linux' },\n" +
        "    culture: { locale: 'en-US', timezone: 'CET' },\n" +
        '    cloud_resource: {}\n' +
        '  },\n' +
        "  environment: 'production',\n" +
        "  release: '2.122.1',\n" +
        '  tags: {\n' +
        "    'event.origin': 'electron',\n" +
        "    'event.environment': 'javascript',\n" +
        "    'event.process': 'GPU',\n" +
        "    git_commit: '67c066b',\n" +
        "    osType: 'Linux',\n" +
        "    osRelease: '6.12.41',\n" +
        "    process: '/nix/store/xspsq6lncqpicfacfvnxj75rbf6rfbr2-ledger-live-desktop-2.122.1-extracted/ledger-live-desktop'\n" +
        '  },\n' +
        "  event_id: 'ce69dc1801a24b1aa909161c389fecdc',\n" +
        "  level: 'warning',\n" +
        `  message: "'GPU' process exited with 'abnormal-exit'",\n` +
        "  platform: 'node',\n" +
        '  timestamp: 1755020659.018,\n' +
        '  sdk: {\n' +
        '    integrations: [\n' +
        "      'SentryMinidump',      'ElectronBreadcrumbs',\n" +
        "      'ElectronNet',         'ElectronContext',\n" +
        "      'ChildProcess',        'NormalizePaths',\n" +
        "      'OnUncaughtException', 'PreloadInjection',\n" +
        "      'AdditionalContext',   'Screenshots',\n" +
        "      'InboundFilters',      'FunctionToString',\n" +
        "      'LinkedErrors',        'Console',\n" +
        "      'NodeFetch',           'OnUnhandledRejection',\n" +
        "      'ContextLines',        'LocalVariablesAsync',\n" +
        "      'Context',             'MainProcessSession'\n" +
        '    ]\n' +
        '  },\n' +
        "  user: { id: 'f57b9ecd-f81c-43e5-a2c8-799644e5f7ca' },\n" +
        '  breadcrumbs: [\n' +
        '    {\n' +
        '      timestamp: 1755020658.603,\n' +
        "      category: 'console',\n" +
        "      level: 'log',\n" +
        "      message: 'Ledger Live 2.122.1'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.605,\n' +
        "      category: 'console',\n" +
        "      level: 'log',\n" +
        `      message: "Ledger Live version: 2.122.1 { type: 'system-info' }"\n` +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.616,\n' +
        "      category: 'console',\n" +
        "      level: 'log',\n" +
        `      message: 'Logs console display setup (main process): {"everyLogs":false,"filters":[]}'\n` +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.739,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.will-finish-launching',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.742,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.ready',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.754,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.session-created',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.842,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.web-contents-created',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.843,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.browser-window-created',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.861,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.gpu-info-update',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.873,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.child-process-gone',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.875,\n' +
        "      type: 'process',\n" +
        "      category: 'child-process',\n" +
        `      message: "'GPU' process exited with 'abnormal-exit'",\n` +
        "      level: 'warning',\n" +
        '      data: [Object]\n' +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020658.877,\n' +
        "      category: 'console',\n" +
        "      level: 'log',\n" +
        "      message: 'SENTRY REPORT {\\n' +\n" +
        "        '  contexts: {\\n' +\n" +
        "        '    trace: {\\n' +\n" +
        `        "      trace_id: 'e880302488d54897b7d399e4333cee0e',\\n" +\n` +
        `        "      span_id: '997bcf3d346bc7e3'\\n" +\n` +
        "        '    },\\n' +\n" +
        "        '    app: {\\n' +\n" +
        `        "      app_start_time: '2025-08-12T17:44:18.376Z',\\n" +\n` +
        "        '      app_memory: 301199360,\\n' +\n" +
        "        '      free_memory: 9012318208,\\n' +\n" +
        `        "      app_name: 'Ledger Live',\\n" +\n` +
        `        "      app_version: '2.122.1',\\n" +\n` +
        "        '      build_type: undefined,\\n' +\n" +
        `        "      app_arch: 'x64'\\n" +\n` +
        "        '    },\\n' +\n" +
        `        "    browser: { name: 'Chrome' },\\n" +\n` +
        `        "    chrome: { name: 'Chrome', type: 'runtime', version: '128.0.6613.84' },\\n" +\n` +
        "        '    device: {\\n' +\n" +
        `        "      boot_time: '2025-08-11T14:20:45.058Z',\\n" +\n` +
        `        "      arch: 'x64',\\n" +\n` +
        "        '      memory_size: 32745668608,\\n' +\n" +
        "        '      free_memory: 9012318208,\\n' +\n" +
        "        '      processor_count: 16,\\n' +\n" +
        `        "      cpu_description: 'AMD Ryzen 7 7700X 8-Core Processor',\\n" +\n` +
        "        '      processor_frequency: 5281,\\n' +\n" +
        `        "      family: 'Desktop',\\n" +\n` +
        "        '      screen_density: 1,\\n' +\n" +
        `        "      screen_resolution: '2560x1440'\\n" +\n` +
        "        '    },\\n' +\n" +
        `        "    node: { name: 'Node', type: 'runtime', version: '20.16.0' },\\n" +\n` +
        `        "    runtime: { name: 'Electron', version: '32.0.2' },\\n" +\n` +
        `        "    os: { kernel_version: '6.12.41', name: 'Linux' },\\n" +\n` +
        `        "    culture: { locale: 'en-US', timezone: 'CET' },\\n" +\n` +
        "        '    cloud_resource: {}\\n' +\n" +
        "        '  },\\n' +\n" +
        `        "  environment: 'production',\\n" +\n` +
        `        "  release: '2.122.1',\\n" +\n` +
        "        '  tags: {\\n' +\n" +
        `        "    'event.origin': 'electron',\\n" +\n` +
        `        "    'event.environment': 'javascript',\\n" +\n` +
        `        "    'event.process': 'GPU',\\n" +\n` +
        `        "    git_commit: '67c066b',\\n" +\n` +
        `        "    osType: 'Linux',\\n" +\n` +
        `        "    osRelease: '6.12.41',\\n" +\n` +
        `        "    process: '/nix/store/xspsq6lncqpicfacfvnxj75rbf6rfbr2-ledger-live-desktop-2.122.1-extracted/ledger-live-desktop'\\n" +\n` +
        "        '  },\\n' +\n" +
        `        "  event_id: '74324640733942d482e58a84978ba396',\\n" +\n` +
        `        "  level: 'warning',\\n" +\n` +
        '        `  message: "\'GPU\' process exited with \'abnormal-exit\'",\\n` +\n' +
        `        "  platform: 'node',\\n" +\n` +
        "        '  timestamp: 1755020658.874,\\n' +\n" +
        "        '  sdk: {\\n' +\n" +
        "        '    integrations: [\\n' +\n" +
        `        "      'SentryMinidump',      'ElectronBreadcrumbs',\\n" +\n` +
        `        "      'ElectronNet',         'ElectronContext',\\n" +\n` +
        `        "      'ChildProcess',        'NormalizePaths',\\n" +\n` +
        `        "      'OnUncaughtException', 'PreloadInjection',\\n" +\n` +
        `        "      'AdditionalContext',   'Screenshots',\\n" +\n` +
        `        "      'InboundFilters',      'FunctionToString',\\n" +\n` +
        `        "      'LinkedErrors',        'Console',\\n" +\n` +
        `        "      'NodeFetch',           'OnUnhandledRejection',\\n" +\n` +
        `        "      'ContextLines',        'LocalVariablesAsync',\\n" +\n` +
        `        "      'Context',             'MainProcessSession'\\n" +\n` +
        "        '    ]\\n' +\n" +
        "        '  },\\n' +\n" +
        `        "  user: { id: 'f57b9ecd-f81c-43e5-a2c8-799644e5f7ca' },\\n" +\n` +
        "        '  breadcrumbs: [\\n' +\n" +
        "        '    {\\n' +\n" +
        "        '      timestamp: 1755020658.603,\\n' +\n" +
        `        "      category: 'console',\\n" +\n` +
        `        "      level: 'log',\\n" +\n` +
        `        "      message: 'Ledger Live 2.122.1'\\n" +\n` +
        "        '    },\\n' +\n" +
        "        '    {\\n' +\n" +
        "        '      timestamp: 1755020658.605,\\n' +\n" +
        `        "      category: 'console',\\n" +\n` +
        `        "      level: 'log',\\n" +\n` +
        '        `      message: "Ledger Live version: 2.122.1 { type: \'system-info\' }"\\n` +\n' +
        "        '    },\\n' +\n" +
        "        '    {\\n' +\n" +
        "        '      timestamp: 1755020658.616,\\n' +\n" +
        `        "      category: 'console',\\n" +\n` +
        `        "      level: 'log',\\n" +\n` +
        '        `      message: \'Logs console display setup (main process): {"everyLogs":false,"filters":[]}\'\\n` +\n' +
        "        '    },\\n' +\n" +
        "        '    {\\n' +\n" +
        "        '      timestamp: 1755020658.739,\\n' +\n" +
        `        "      category: 'electron',\\n" +\n` +
        `        "      message: 'app.will-finish-launching',\\n" +\n` +
        `        "      type: 'ui'\\n" +\n` +
        "        '    },\\n' +\n" +
        "        '    {\\n' +\n" +
        "        '      timestamp: 1755020658.742,\\n' +\n" +
        `        "      category: 'electron',\\n" +\n` +
        `        "      message: 'app.ready',\\n" +\n` +
        `        "      type: 'ui'\\n" +\n` +
        "        '    },\\n' +\n" +
        "        '    {\\n' +\n" +
        "        '      timestamp: 1755020658.754,\\n' +\n" +
        `        "      category: 'electron',\\n" +\n` +
        `        "      message: 'app.session-created',\\n" +\n` +
        `        "      type: 'ui'\\n" +\n` +
        "        '    },\\n' +\n" +
        "        '    {\\n' +\n" +
        "        '      timestamp: 1755020658.842,\\n' +\n" +
        `        "      category: 'electron',\\n" +\n` +
        `        "      message: 'app.web-contents-created',\\n" +\n` +
        `        "      type: 'ui'\\n" +\n` +
        "        '    },\\n' +\n" +
        "        '    {\\n' +\n" +
        "        '      timestamp: 1755020658.843,\\n' +\n" +
        `        "      category: 'electron',\\n" +\n` +
        `        "      message: 'app.browser-window-created',\\n" +\n` +
        `        "      type: 'ui'\\n" +\n` +
        "        '    },\\n' +\n" +
        "        '    {\\n' +\n" +
        "        '      timestamp: 1755020658.861,\\n' +\n" +
        `        "      category: 'electron',\\n" +\n` +
        `        "      message: 'app.gpu-info-update',\\n" +\n` +
        `        "      type: 'ui'\\n" +\n` +
        "        '    },\\n' +\n" +
        "        '    {\\n' +\n" +
        "        '      timestamp: 1755020658.873,\\n' +\n" +
        `        "      category: 'electron',\\n" +\n` +
        `        "      message: 'app.child-process-gone',\\n" +\n` +
        `        "      type: 'ui'\\n" +\n` +
        "        '    }\\n' +\n" +
        "        '  ],\\n' +\n" +
        "        '  sdkProcessingMetadata: {\\n' +\n" +
        "        '    dynamicSamplingContext: {\\n' +\n" +
        `        "      environment: 'production',\\n" +\n` +
        `        "      release: '2.122.1',\\n" +\n` +
        `        "      public_key: '5729b6ee405f416a8998ae4d43c87d58',\\n" +\n` +
        `        "      trace_id: 'e880302488d54897b7d399e4333cee0e'\\n" +\n` +
        "        '    }\\n' +\n" +
        "        '  }\\n' +\n" +
        "        '}'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020659.004,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.gpu-info-update',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1755020659.017,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.child-process-gone',\n" +
        "      type: 'ui'\n" +
        '    }\n' +
        '  ],\n' +
        '  sdkProcessingMetadata: {\n' +
        '    dynamicSamplingContext: '... 177 more characters
    },
    {
      timestamp: 1755020659.179,
      category: 'electron',
      message: 'app.gpu-info-update',
      type: 'ui'
    },
    {
      timestamp: 1755020659.211,
      category: 'electron',
      message: 'app.child-process-gone',
      type: 'ui'
    }
  ],
  sdkProcessingMetadata: {
    dynamicSamplingContext: {
      environment: 'production',
      release: '2.122.1',
      public_key: '5729b6ee405f416a8998ae4d43c87d58',
      trace_id: 'e880302488d54897b7d399e4333cee0e'
    }
  }
}
spawned internal process 734143
init
APPIMAGE env is not defined, current application is not an AppImage
```
### Additional context

This might be relevant: #309800

Looking at the error it seems like the GPU might be relevant, so below you will find my system specs in case it helps.
- CPU: AMD Ryzen 7 7700X (16) @ 5.57 GHz
- GPU 1: AMD Radeon RX 7900 XT [Discrete]
- GPU 2: AMD Raphael [Integrated]
- DE: Plasma 6

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.41, NixOS, 25.11 (Xantusia), 25.11.20250809.85dbfc7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/c39q7pww80997lz0fyqxpvsr29q6f7ld-source`

### Notify maintainers

@andresilva @thedavidmeister @nyanloutre @RaghavSood @Th0rgal

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/433150
