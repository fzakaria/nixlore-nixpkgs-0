From: "lapkowski" <lapkowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fooyin
Date: Wed, 29 Oct 2025 23:59:01 +0000
Message-ID: <456856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456856
X-GitHub-Login: lapkowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. Build fooyin:
`nix-build https://github.com/NixOS/nixpkgs/archive/master.tar.gz --attr fooyin`

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output
```console
[ 83%] Building CXX object src/plugins/tageditor/CMakeFiles/tageditor.dir/tageditorview.cpp.o
/build/source/src/plugins/vumeter/vumeterwidget.cpp:126:17: error: ‘QElapsedTimer’ was not declared in this scope; did you mean ‘QBasicTimer’?
  126 |     std::vector<QElapsedTimer> m_lastPeakTimers;
      |                 ^~~~~~~~~~~~~
      |                 QBasicTimer
/build/source/src/plugins/vumeter/vumeterwidget.cpp:126:30: error: template argument 1 is invalid
  126 |     std::vector<QElapsedTimer> m_lastPeakTimers;
      |                              ^
/build/source/src/plugins/vumeter/vumeterwidget.cpp:126:30: error: template argument 2 is invalid
/build/source/src/plugins/vumeter/vumeterwidget.cpp:126:10: error: ‘<expression error>’ in namespace ‘std’ does not name a type
  126 |     std::vector<QElapsedTimer> m_lastPeakTimers;
      |          ^~~~~~~~~~~~~~~~~~~~~
/build/source/src/plugins/vumeter/vumeterwidget.cpp:149:5: error: ‘QElapsedTimer’ does not name a type; did you mean ‘QBasicTimer’?
  149 |     QElapsedTimer m_elapsedTimer;
      |     ^~~~~~~~~~~~~
      |     QBasicTimer
/build/source/src/plugins/vumeter/vumeterwidget.cpp: In member function ‘void Fooyin::VuMeter::VuMeterWidgetPrivate::reset()’:
/build/source/src/plugins/vumeter/vumeterwidget.cpp:185:27: error: ‘m_lastPeakTimers’ was not declared in this scope
  185 |     std::ranges::for_each(m_lastPeakTimers, &QElapsedTimer::start);
      |                           ^~~~~~~~~~~~~~~~
/build/source/src/plugins/vumeter/vumeterwidget.cpp:185:46: error: ‘QElapsedTimer’ has not been declared
  185 |     std::ranges::for_each(m_lastPeakTimers, &QElapsedTimer::start);
      |                                              ^~~~~~~~~~~~~
/build/source/src/plugins/vumeter/vumeterwidget.cpp: In member function ‘void Fooyin::VuMeter::VuMeterWidgetPrivate::calculatePeak()’:
/build/source/src/plugins/vumeter/vumeterwidget.cpp:226:32: error: ‘m_elapsedTimer’ was not declared in this scope; did you mean ‘elapsedTime’?
  226 |     const qint64 elapsedTime = m_elapsedTimer.restart();
      |                                ^~~~~~~~~~~~~~
      |                                elapsedTime
/build/source/src/plugins/vumeter/vumeterwidget.cpp: In member function ‘void Fooyin::VuMeter::VuMeterWidgetPrivate::updateChannelLevels(int, qint64, qint64, float, bool&)’:
/build/source/src/plugins/vumeter/vumeterwidget.cpp:260:23: error: ‘m_lastPeakTimers’ was not declared in this scope
  260 |     auto& peakTimer = m_lastPeakTimers.at(channel);
      |                       ^~~~~~~~~~~~~~~~
/build/source/src/plugins/vumeter/vumeterwidget.cpp: In member function ‘void Fooyin::VuMeter::VuMeterWidgetPrivate::playStateChanged(Fooyin::Player::PlayState)’:
/build/source/src/plugins/vumeter/vumeterwidget.cpp:586:13: error: ‘m_elapsedTimer’ was not declared in this scope
  586 |             m_elapsedTimer.start();
      |             ^~~~~~~~~~~~~~
/build/source/src/plugins/vumeter/vumeterwidget.cpp: In member function ‘void Fooyin::VuMeter::VuMeterWidget::renderBuffer(const Fooyin::AudioBuffer&)’:
/build/source/src/plugins/vumeter/vumeterwidget.cpp:661:8: error: ‘class Fooyin::VuMeter::VuMeterWidgetPrivate’ has no member named ‘m_lastPeakTimers’
  661 |     p->m_lastPeakTimers.resize(channels);
      |        ^~~~~~~~~~~~~~~~
/build/source/src/plugins/vumeter/vumeterwidget.cpp: In lambda function:
/build/source/src/plugins/vumeter/vumeterwidget.cpp:709:20: error: ‘class Fooyin::VuMeter::VuMeterWidgetPrivate’ has no member named ‘m_lastPeakTimers’
  709 |                 p->m_lastPeakTimers.at(i).start();
      |                    ^~~~~~~~~~~~~~~~
```
### Additional context

Seems to be related to this issue: https://github.com/fooyin/fooyin/issues/724

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`

### Notify maintainers

@peterhoeg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/456856
