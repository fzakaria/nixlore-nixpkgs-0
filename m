From: "Yukkku" <Yukkku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: musescore: can't open "New score" window
Date: Sat, 11 Jul 2026 15:14:01 +0000
Message-ID: <540783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540783
X-GitHub-Login: Yukkku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When trying to create a new score in MuseScore, the application encounters an error and fails to proceed.
This issue does not occur when using AppImage.

### Steps to reproduce

+ run `nix run nixpkgs#musescore`
+ Click on "New score"

### Expected behaviour

"New score" window open

### Screenshots

_No response_

### Relevant log output

```console
$ nix run nixpkgs#musescore
00:02:31.166 | INFO  | main_thread     | GlobalModule::onPreInit | log path: /home/yukkku/.local/share/MuseScore/MuseScore4/logs/MuseScore_260712_000231.log
00:02:31.167 | INFO  | main_thread     | GlobalModule::onPreInit | === Started MuseScore Studio 4.7.3, build: 1 ===
00:02:31.173 | INFO  | main_thread     | LanguagesService::effectiveLanguageCode | System languages: QVariant(QStringList, QList("en-Latn-US", "en-US", "en-Latn", "en")) 
00:02:31.173 | INFO  | main_thread     | MultiProcessProvider::init | our instance id is: d7c40141ad484cad9de2c59c8f38e846
00:02:31.173 | INFO  | main_thread     | IpcChannel::setupConnection | starting ipc server
00:02:31.173 | INFO  | 139890249701056 | IpcServer::listen | ipc server: client with id "d7c40141ad484cad9de2c59c8f38e846"  has connected
00:02:31.174 | INFO  | main_thread     | IpcSocket::connect | success connected to ipc server
00:02:31.178 | WARN  | main_thread     | DiagnosticsModule::onInit | crash handling disabled
00:02:31.178 | INFO  | 139890037618368 | StartAudioController::th_setupEngine | begin engine run
00:02:31.178 | INFO  | 139890037618368 | StartAudioController::th_setupEngine | audio engine running
00:02:31.196 | INFO  | main_thread     | AlsaAudioDriver::open | Connected to default with bufferSize 1024, sampleRate 44100, channels:  2
00:02:31.196 | INFO  | main_thread     | AudioDriverController::open | Used audio driver: ALSA, opened: success, device: default
00:02:31.196 | INFO  | main_thread     | MuseSamplerResolver::init | MuseSampler library not found: /home/yukkku/.local/share/MuseSampler/lib/libMuseSamplerCoreLib.so
00:02:31.220 | INFO  | main_thread     | FFmpegLibHandler::loadLib | FFmpeg loaded: avutil=/nix/store/9sbhlnp3pc0rbammkdgz4r9sl4dwb8jm-ffmpeg-8.1.1-lib/lib/libavutil.so.60, avcodec=/nix/store/9sbhlnp3pc0rbammkdgz4r9sl4dwb8jm-ffmpeg-8.1.1-lib/lib/libavcodec.so.62, avformat=/nix/store/9sbhlnp3pc0rbammkdgz4r9sl4dwb8jm-ffmpeg-8.1.1-lib/lib/libavformat.so.62, swscale=/nix/store/9sbhlnp3pc0rbammkdgz4r9sl4dwb8jm-ffmpeg-8.1.1-lib/lib/libswscale.so.9, swresample=/nix/store/9sbhlnp3pc0rbammkdgz4r9sl4dwb8jm-ffmpeg-8.1.1-lib/lib/libswresample.so.6
00:02:31.226 | INFO  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/yukkku/.local/share/MuseScore/MuseScore4/musescorecom_cred.dat
00:02:31.226 | INFO  | main_thread     | AbstractCloudService::readTokens | Could not find the tokens file: /home/yukkku/.local/share/MuseScore/MuseScore4/audiocom_cred.dat
00:02:31.506 | ERROR | main_thread     | ExtensionsConfiguration::manifestConfigs | failed read config data, err: [406] An error occurred when reading from the file, file: /home/yukkku/.local/share/MuseScore/MuseScore4/plugins/plugins.json
00:02:31.647 | INFO  | main_thread     | GuiApp::setup   | Using graphics api: "opengl" 
00:02:31.647 | INFO  | main_thread     | GuiApp::setup   | Gui platform: "xcb" 
00:02:31.647 | INFO  | main_thread     | GuiApp::setup   | Detecting problems with graphics api
00:02:31.647 | INFO  | main_thread     | GuiApp::setupNewContext | New context created with id: 0
00:02:31.807 | WARN  | 139889291028160 | Qt              | Member enabled of the object QQuickPinchArea overrides a member of the base object. Consider renaming it or adding final or override specifier
00:02:31.946 | WARN  | 139889291028160 | Qt              | Member implicitWidth of the object QQuickItem_QML_769 overrides a member of the base object. Consider renaming it or adding final or override specifier
00:02:32.183 | INFO  | main_thread     | main            | "SSL Info: supported: 1, build: OpenSSL 3.6.2 7 Apr 2026, runtime: OpenSSL 3.6.2 7 Apr 2026, active backend: openssl, available backends: cert-only, openssl" 
00:02:32.194 | INFO  | 139890037618368 | AudioEngine::setOutputSpec | [OutputSpec] sampleRate: 44100, samplesPerChannel: 1024, audioChannelCount: 2
00:02:32.194 | INFO  | main_thread     | AudioDriverController::setNewDriver | Available output devices changed, checking connection...
00:02:32.205 | INFO  | 139889993803456 | {anonymous}::alsaThread | exit
00:02:32.260 | INFO  | main_thread     | AlsaAudioDriver::open | Connected to default with bufferSize 1024, sampleRate 44100, channels:  2
00:02:32.274 | INFO  | 139890037618368 | SoundFontRepository::loadSoundFonts | try add sound font: file:///nix/store/vrs8026lbgqiy9iln4p1zbafb8flfjg4-musescore-4.7.3/share/mscore-4.7/sound/MS%20Basic.sf3
00:02:32.312 | INFO  | 139890037618368 | SoundFontRepository::doAddSoundFont | added sound font, uri: file:///nix/store/vrs8026lbgqiy9iln4p1zbafb8flfjg4-musescore-4.7.3/share/mscore-4.7/sound/MS%20Basic.sf3
00:02:32.312 | INFO  | 139890037618368 | SoundFontRepository::loadSoundFonts | remaining: 0, total: 1
00:02:32.313 | INFO  | 139890037618368 | SoundFontRepository::loadSoundFonts | all added notify about sound fonts changed
00:02:32.313 | INFO  | 139890037618368 | AudioEngine::init | [OutputSpec] sampleRate: 44100, samplesPerChannel: 1024, audioChannelCount: 2
00:02:32.329 | INFO  | main_thread     | GuiApp::setup   | No problems detected with graphics api
00:02:38.869 | INFO  | main_thread     | ActionsDispatcher::doDispatch | try call action: file-new
00:02:38.906 | WARN  | main_thread     | Qt              | qrc:/qt/qml/MuseScore/Project/internal/NewScore/TimeSignatureFraction.qml:83:9: Cannot set properties on navigation as it is null
00:02:38.915 | WARN  | main_thread     | Qt              | qrc:/qt/qml/MuseScore/InstrumentsScene/internal/FamilyView.qml:82:9: Cannot set properties on navigation as it is null
00:02:38.915 | WARN  | main_thread     | Qt              | qrc:/qt/qml/MuseScore/Project/internal/NewScore/MeasuresSettings.qml:60: TypeError: Cannot read property 'measureCount' of null
00:02:38.915 | WARN  | main_thread     | Qt              | qrc:/qt/qml/MuseScore/Project/internal/NewScore/MeasuresSettings.qml:101: TypeError: Cannot read property 'withPickupMeasure' of null
00:02:38.915 | WARN  | main_thread     | Qt              | qrc:/qt/qml/MuseScore/Project/internal/NewScore/TimeSignatureFraction.qml:39: TypeError: Cannot read property 'panel' of null
00:02:38.915 | WARN  | main_thread     | Qt              | qrc:/qt/qml/MuseScore/Project/internal/NewScore/TimeSignatureFraction.qml:97: TypeError: Cannot read property 'length' of null
00:02:38.915 | WARN  | main_thread     | Qt              | qrc:/qt/qml/Muse/Ui/InteractiveProvider.qml:112: TypeError: Value is null and could not be converted to an object
00:02:38.915 | ERROR | main_thread     | InteractiveProvider::toRet | ASSERT FAILED:    jsobj.contains("errcode")    /build/source/src/framework/ui/view/interactiveprovider.cpp:616
00:02:38.915 | ERROR | main_thread     | InteractiveProvider::openFunc | failed open err: [1] , uri: musescore://project/newscore
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260705.d407951`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/ifpab9hxqmk2biwy594da8ipxzsp3y4s-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/540783
