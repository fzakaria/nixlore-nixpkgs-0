From: "thbemme" <thbemme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lm_sensors: Configuration in /etc/sensors.d ignored
Date: Tue, 18 Aug 2026 14:42:20 +0000
Message-ID: <437830.c5329798375@nixpkgs.nixlore.dev>
In-Reply-To: <437830@nixpkgs.nixlore.dev>
References: <437830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437830#issuecomment-5329798375
X-GitHub-Login: thbemme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was solved for me with sensor config mentioned above:

```shell
(~) sensors
zenpower-pci-00c3
Adapter: PCI adapter
SVI2_Core:     1.24 V
SVI2_SoC:    969.00 mV
Tdie:         +38.2°C  (high = +95.0°C)
Tctl:         +38.2°C
Tccd1:        +42.2°C
SVI2_P_Core:  29.50 W
SVI2_P_SoC:    5.13 W
SVI2_C_Core:  22.40 A
SVI2_C_SoC:    5.30 A

nvme-pci-0100
Adapter: PCI adapter
Composite:    +50.9°C  (low  =  -5.2°C, high = +83.8°C)
                       (crit = +87.8°C)

nct6795-isa-0a20
Adapter: ISA adapter
Vcore:           1.09 V  (min =  +0.00 V, max =  +1.74 V)
AVCC:            3.42 V  (min =  +2.98 V, max =  +3.63 V)
+3.3V:           3.39 V  (min =  +2.98 V, max =  +3.63 V)
3VSB:            3.41 V  (min =  +2.98 V, max =  +3.63 V)
Vbat:            3.33 V  (min =  +2.70 V, max =  +3.63 V)
CPU Fan:        258 RPM  (min =    0 RPM)
SYSTIN:         +41.0°C  (high =  +0.0°C, hyst =  +0.0°C)  ALARM  sensor = CPU diode
CPUTIN:         +35.0°C  (high = +115.0°C, hyst = +90.0°C)  sensor = thermistor
AUXTIN0:        +42.0°C  (high = +115.0°C, hyst = +90.0°C)  sensor = thermistor
SMBUSMASTER 0:  +38.0°C
TSI0_TEMP:      +38.2°C
pwm1:               64%  (mode = pwm)  MANUAL CONTROL
pwm2:                0%  (mode = pwm)
pwm3:               76%  (mode = pwm)
pwm4:               74%  (mode = pwm)
pwm5:               64%  (mode = pwm)  MANUAL CONTROL
intrusion0:    ALARM
intrusion1:    ALARM
beep_enable:   disabled

amdgpu-pci-2b00
Adapter: PCI adapter
vddgfx:      862.00 mV
GPU Fan:        0 RPM  (min =    0 RPM, max = 3300 RPM)
edge:         +39.0°C  (crit = +110.0°C, hyst = -273.1°C)
                       (emerg = +115.0°C)
junction:     +44.0°C  (crit = +110.0°C, hyst = -273.1°C)
                       (emerg = +115.0°C)
mem:          +40.0°C  (crit = +105.0°C, hyst = -273.1°C)
                       (emerg = +110.0°C)
PPT:          12.00 W  (cap = 194.00 W)
pwm1:              0%
sclk:          30 MHz
mclk:          96 MHz
```
