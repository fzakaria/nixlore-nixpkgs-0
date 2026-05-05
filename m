From: "mikeBoterf" <mikeBoterf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcamera: add IMX471 sensor helper and properties for ThinkPad X9 webcam
Date: Tue, 05 May 2026 05:25:00 +0000
Message-ID: <516743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516743
X-GitHub-Login: mikeBoterf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Sony IMX471 sensor (used in Lenovo ThinkPad X9-14 Gen 1 and other laptops with Intel IPU7) works with libcamera's simple pipeline handler but requires a sensor helper and static properties entry.

Without these, libcamerasrc fails with `Internal data stream error` because the SoftISP AGC cannot convert between gain codes and real gain values.

**Patches needed (~15 lines total):**

`src/ipa/libipa/camera_sensor_helper.cpp` — Add `CameraSensorHelperImx471` with `AnalogueGainLinear{ 0, 1024, -1, 1024 }`

`src/libcamera/sensor/camera_sensor_properties.cpp` — Add imx471 entry with `unitCellSize { 1000, 1000 }`

Gain formula derived from community testing. Unit cell size confirmed at 1.0µm per Sony spec.

**References:**
- Community branch: https://github.com/gdamjan/libcamera/tree/thinkpad-x9
- Intel ipu6-drivers discussion: https://github.com/intel/ipu6-drivers/issues/346
- ArchWiki: https://wiki.archlinux.org/title/Lenovo_Thinkpad_X9

---
GitHub: https://github.com/NixOS/nixpkgs/issues/516743
