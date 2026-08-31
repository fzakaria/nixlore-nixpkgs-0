From: "eiis1000" <eiis1000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: musescore: invalid memory reference
Date: Mon, 31 Aug 2026 05:13:21 +0000
Message-ID: <558243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558243
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Running `nix run github:NixOS/nixpkgs/nixos-26.05#musescore` crashes approx immediately. 

### Steps to reproduce

Run `nix run github:NixOS/nixpkgs/nixos-26.05#musescore`.

### Expected behaviour

Program launches...

### Screenshots

_No response_

### Relevant log output

```console
01:12:26.777 | INFO  | main_thread     | GlobalModule::onPreInit | log path: /home/eabr/.local/share/MuseScore/MuseScore4/logs/MuseScore_260831_011226.log
01:12:26.777 | INFO  | main_thread     | GlobalModule::onPreInit | === Started MuseScore Studio 4.7.0, build: 1 ===
01:12:26.784 | INFO  | main_thread     | LanguagesService::effectiveLanguageCode | System languages: QVariant(QStringList, QList("en-Latn-US", "en-US", "en-Latn", "en")) 
01:12:26.784 | INFO  | main_thread     | MultiProcessProvider::init | our instance id is: b0d7ba991abd418eabf50ae3a16813e3
01:12:26.784 | INFO  | main_thread     | IpcChannel::setupConnection | starting ipc server
01:12:26.785 | INFO  | 131856388863680 | IpcServer::listen | ipc server: client with id "b0d7ba991abd418eabf50ae3a16813e3"  has connected
01:12:26.785 | INFO  | main_thread     | IpcSocket::connect | success connected to ipc server
01:12:26.797 | WARN  | main_thread     | DiagnosticsModule::onInit | crash handling disabled
01:12:26.797 | WARN  | main_thread     | AudioDriverController::createDriver | PipeWire is required but is not available, ALSA will be used
01:12:26.797 | INFO  | 131856099964608 | StartAudioController::th_setupEngine | begin engine run
01:12:26.797 | INFO  | 131856099964608 | StartAudioController::th_setupEngine | audio engine running
01:12:26.811 | INFO  | main_thread     | AlsaAudioDriver::open | Connected to default with bufferSize 1024, sampleRate 44100, channels:  2
01:12:26.811 | INFO  | main_thread     | AudioDriverController::open | Used audio driver: ALSA, opened: success, device: default
01:12:26.813 | ERROR | main_thread     | MuseSamplerLibHandler::init | Could not init lib
01:12:26.813 | ERROR | main_thread     | MuseSamplerResolver::init | Could not init MuseSampler: /home/eabr/.local/share/MuseSampler/lib/libMuseSamplerCoreLib.so, version: 0.105.1
01:12:26.817 | INFO  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/eabr/.local/share/MuseScore/MuseScore4/musescorecom_cred.dat
01:12:26.818 | INFO  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/eabr/.local/share/MuseScore/MuseScore4/audiocom_cred.dat
01:12:27.058 | ERROR | main_thread     | ExtensionsConfiguration::manifestConfigs | failed read config data, err: [406] An error occurred when reading from the file, file: /home/eabr/.local/share/MuseScore/MuseScore4/plugins/plugins.json
01:12:27.211 | INFO  | main_thread     | GuiApp::setup   | Using graphics api: "opengl" 
01:12:27.211 | INFO  | main_thread     | GuiApp::setup   | Gui platform: "xcb" 
01:12:27.211 | INFO  | main_thread     | GuiApp::setup   | Detecting problems with graphics api
01:12:27.211 | INFO  | main_thread     | GuiApp::setupNewContext | New context created with id: 0
01:12:27.272 | WARN  | 131855494399680 | Qt              | Member implicitWidth of the object QQuickItem_QML_77 overrides a member of the base object. Consider renaming it or adding final or override specifier
01:12:27.330 | WARN  | 131855494399680 | Qt              | Member enabled of the object QQuickPinchArea overrides a member of the base object. Consider renaming it or adding final or override specifier
01:12:27.643 | ERROR | main_thread     | crashCallback   | Oops! Application crashed with signal: [11] SIGSEGV-Invalid memory reference
01:12:26.777 | INFO  | main_thread     | GlobalModule::onPreInit | log path: /home/eabr/.local/share/MuseScore/MuseScore4/logs/MuseScore_260831_011226.log
01:12:26.777 | INFO  | main_thread     | GlobalModule::onPreInit | === Started MuseScore Studio 4.7.0, build: 1 ===
01:12:26.784 | INFO  | main_thread     | LanguagesService::effectiveLanguageCode | System languages: QVariant(QStringList, QList("en-Latn-US", "en-US", "en-Latn", "en")) 
01:12:26.784 | INFO  | main_thread     | MultiProcessProvider::init | our instance id is: b0d7ba991abd418eabf50ae3a16813e3
01:12:26.784 | INFO  | main_thread     | IpcChannel::setupConnection | starting ipc server
01:12:26.785 | INFO  | 131856388863680 | IpcServer::listen | ipc server: client with id "b0d7ba991abd418eabf50ae3a16813e3"  has connected
01:12:26.785 | INFO  | main_thread     | IpcSocket::connect | success connected to ipc server
01:12:26.797 | WARN  | main_thread     | DiagnosticsModule::onInit | crash handling disabled
01:12:26.797 | WARN  | main_thread     | AudioDriverController::createDriver | PipeWire is required but is not available, ALSA will be used
01:12:26.797 | INFO  | 131856099964608 | StartAudioController::th_setupEngine | begin engine run
01:12:26.797 | INFO  | 131856099964608 | StartAudioController::th_setupEngine | audio engine running
01:12:26.811 | INFO  | main_thread     | AlsaAudioDriver::open | Connected to default with bufferSize 1024, sampleRate 44100, channels:  2
01:12:26.811 | INFO  | main_thread     | AudioDriverController::open | Used audio driver: ALSA, opened: success, device: default
01:12:26.813 | ERROR | main_thread     | MuseSamplerLibHandler::init | Could not init lib
01:12:26.813 | ERROR | main_thread     | MuseSamplerResolver::init | Could not init MuseSampler: /home/eabr/.local/share/MuseSampler/lib/libMuseSamplerCoreLib.so, version: 0.105.1
01:12:26.817 | INFO  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/eabr/.local/share/MuseScore/MuseScore4/musescorecom_cred.dat
01:12:26.818 | INFO  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/eabr/.local/share/MuseScore/MuseScore4/audiocom_cred.dat
01:12:27.058 | ERROR | main_thread     | ExtensionsConfiguration::manifestConfigs | failed read config data, err: [406] An error occurred when reading from the file, file: /home/eabr/.local/share/MuseScore/MuseScore4/plugins/plugins.json
01:12:27.211 | INFO  | main_thread     | GuiApp::setup   | Using graphics api: "opengl" 
01:12:27.211 | INFO  | main_thread     | GuiApp::setup   | Gui platform: "xcb" 
01:12:27.211 | INFO  | main_thread     | GuiApp::setup   | Detecting problems with graphics api
01:12:27.211 | INFO  | main_thread     | GuiApp::setupNewContext | New context created with id: 0
01:12:27.272 | WARN  | 131855494399680 | Qt              | Member implicitWidth of the object QQuickItem_QML_77 overrides a member of the base object. Consider renaming it or adding final or override specifier
01:12:27.330 | WARN  | 131855494399680 | Qt              | Member enabled of the object QQuickPinchArea overrides a member of the base object. Consider renaming it or adding final or override specifier
01:12:27.643 | ERROR | main_thread     | crashCallback   | Oops! Application crashed with signal: [11] SIGSEGV-Invalid memory reference
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.1, NixOS, 26.05 (Yarara), 26.05.20260827.d57af92`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/p2zzpis4b9gr029pffclrgc4b696h4rc-source`



### Notify maintainers

@vandenoever @doronbehar @sarunint

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/558243
