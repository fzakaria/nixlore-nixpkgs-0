From: "atomicptr" <atomicptr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odin: makes symlinks for wgpu-native library where odin expects and updates license to zlib
Date: Tue, 12 May 2026 17:25:12 +0000
Message-ID: <518950.c4433060336@nixpkgs.nixlore.dev>
In-Reply-To: <518950@nixpkgs.nixlore.dev>
References: <518950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518950#issuecomment-4433060336
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about WGPU / Vulkan / etc,  so I was trying to test this via this badly refactored example
```odin
package triangle

import "base:runtime"
import "core:fmt"
import "core:time"
import "vendor:glfw"
import "vendor:wgpu"

EXAMPLE_TITLE :: "Colored Triangle"

TRIANGLE_WGSL :: `
struct VertexOutput {
    @builtin(position) position: vec4f,
    @location(0) color: vec3f,
}

@vertex
fn vs_main(
    @builtin(vertex_index) in_vertex_index: u32
) -> VertexOutput {
    var pos = array(
        vec2f( 0.0,  1.0),  // Top vertex
        vec2f(-1.0, -1.0),  // Bottom left vertex
        vec2f( 1.0, -1.0)   // Bottom right vertex
    );

    // Define colors for each vertex
    var colors = array(
        vec3f(1.0, 0.0, 0.0),  // Red for top vertex
        vec3f(0.0, 1.0, 0.0),  // Green for bottom left
        vec3f(0.0, 0.0, 1.0)   // Blue for bottom right
    );

    var output: VertexOutput;
    output.position = vec4f(pos[in_vertex_index], 0.0, 1.0);
    output.color = colors[in_vertex_index];
    return output;
}

@fragment
fn fs_main(
    @location(0) color: vec3f
) -> @location(0) vec4f {
	return vec4f(color, 1.0);
}
`

state: struct {
	ctx:             runtime.Context,
	os:              OS,
	instance:        wgpu.Instance,
	surface:         wgpu.Surface,
	adapter:         wgpu.Adapter,
	device:          wgpu.Device,
	queue:           wgpu.Queue,
	config:          wgpu.SurfaceConfiguration,
	render_pipeline: wgpu.RenderPipeline,
}

main :: proc() {
	state.ctx = context

	os_init()

	when ODIN_OS != .JS {
		wgpu.SetLogLevel(.Warn)
	}

	instance_extras: wgpu.InstanceExtras
	instance_extras.sType = .InstanceExtras
	instance_extras.backends = {.Vulkan, .GL, .Metal, .DX12, .BrowserWebGPU}
	state.instance = wgpu.CreateInstance(&wgpu.InstanceDescriptor{nextInChain = &instance_extras})

	state.surface = os_get_surface(state.instance)

	adapter_options := wgpu.RequestAdapterOptions {
		featureLevel      = .Core,
		compatibleSurface = state.surface,
		powerPreference   = .HighPerformance,
	}

	wgpu.InstanceRequestAdapter(
		state.instance,
		&adapter_options,
		{mode = .AllowSpontaneos, callback = on_adapter},
	)

	on_adapter :: proc "c" (
		status: wgpu.RequestAdapterStatus,
		adapter: wgpu.Adapter,
		message: string,
		userdata1: rawptr,
		userdata2: rawptr,
	) {
		context = state.ctx
		if status != .Success || adapter == nil {
			fmt.panicf("request adapter failure: [%v] %s", status, message)
		}
		state.adapter = adapter

		device_descriptor: wgpu.DeviceDescriptor

		when ODIN_OS != .JS {
			adapter_info, info_status := wgpu.AdapterGetInfo(adapter)
			if info_status != .Success {
				fmt.panicf("Failed to get adapter info: [%v]", info_status)
			}
			defer wgpu.AdapterInfoFreeMembers(adapter_info)

			fmt.println("Selected adapter:")
			fmt.printf("  vendor: %s\n", adapter_info.vendor)
			fmt.printf("  architecture: %s\n", adapter_info.architecture)
			fmt.printf("  device: %s\n", adapter_info.device)
			fmt.printf("  description: %s\n", adapter_info.description)
			fmt.printf("  backend: %v\n", adapter_info.backendType)
			fmt.printf("  type: %v\n", adapter_info.adapterType)

			device_descriptor.label = adapter_info.device
		}

		wgpu.AdapterRequestDevice(
			adapter,
			&device_descriptor,
			{mode = .AllowSpontaneos, callback = on_device},
		)
	}

	on_device :: proc "c" (
		status: wgpu.RequestDeviceStatus,
		device: wgpu.Device,
		message: string,
		userdata1: rawptr,
		userdata2: rawptr,
	) {
		context = state.ctx
		if status != .Success || device == nil {
			fmt.panicf("request device failure: [%v] %s", status, message)
		}
		state.device = device

		state.queue = wgpu.DeviceGetQueue(state.device)

		caps, caps_status := wgpu.SurfaceGetCapabilities(state.surface, state.adapter)
		if caps_status != .Success {
			fmt.panicf("Failed to get surface capabilities: [%v]", caps_status)
		}

		preferred_format := caps.formats[0]

		wgpu.SurfaceCapabilitiesFreeMembers(caps)

		width, height := os_get_framebuffer_size()

		state.config = wgpu.SurfaceConfiguration {
			device      = state.device,
			usage       = {.RenderAttachment},
			format      = preferred_format,
			width       = width,
			height      = height,
			presentMode = .Fifo,
			alphaMode   = .Auto,
		}

		wgpu.SurfaceConfigure(state.surface, &state.config)

		wgsl_source := wgpu.ShaderSourceWGSL {
			sType = .ShaderSourceWGSL,
			code  = string(TRIANGLE_WGSL),
		}

		shader_module := wgpu.DeviceCreateShaderModule(
			state.device,
			&wgpu.ShaderModuleDescriptor {
				label = EXAMPLE_TITLE + " Module",
				nextInChain = &wgsl_source.chain,
			},
		)

		state.render_pipeline = wgpu.DeviceCreateRenderPipeline(
			state.device,
			&wgpu.RenderPipelineDescriptor {
				label = EXAMPLE_TITLE + " Render Pipeline",
				vertex = {module = shader_module, entryPoint = "vs_main"},
				fragment = &wgpu.FragmentState {
					module = shader_module,
					entryPoint = "fs_main",
					targetCount = 1,
					targets = &wgpu.ColorTargetState {
						format = state.config.format,
						writeMask = wgpu.ColorWriteMaskFlags_All,
					},
				},
				primitive = {topology = .TriangleList, frontFace = .CCW, cullMode = .None},
				multisample = {count = 1, mask = max(u32)},
			},
		)

		wgpu.ShaderModuleRelease(shader_module)

		os_run()
	}
}

resize :: proc "c" () {
	context = state.ctx

	state.config.width, state.config.height = os_get_framebuffer_size()
	wgpu.SurfaceConfigure(state.surface, &state.config)
}

frame :: proc "c" (dt: f32) {
	context = state.ctx

	surface_texture := wgpu.SurfaceGetCurrentTexture(state.surface)
	switch surface_texture.status {
	case .SuccessOptimal, .SuccessSuboptimal:
	case .Timeout, .Outdated, .Lost:
		if surface_texture.texture != nil {
			wgpu.TextureRelease(surface_texture.texture)
		}
		resize()
		return
	case .Occluded:
		if surface_texture.texture != nil {
			wgpu.TextureRelease(surface_texture.texture)
		}
		return
	case .Error:
		fmt.panicf("[triangle] get_current_texture status=%v", surface_texture.status)
	}
	defer wgpu.TextureRelease(surface_texture.texture)

	frame := wgpu.TextureCreateView(surface_texture.texture)
	defer wgpu.TextureViewRelease(frame)

	encoder := wgpu.DeviceCreateCommandEncoder(state.device)
	defer wgpu.CommandEncoderRelease(encoder)

	color_attachment := wgpu.RenderPassColorAttachment {
		view       = frame,
		depthSlice = wgpu.DEPTH_SLICE_UNDEFINED,
		loadOp     = .Clear,
		storeOp    = .Store,
		clearValue = {0.0, 0.0, 0.0, 1.0},
	}

	render_pass_descriptor := wgpu.RenderPassDescriptor {
		label                = "Render pass descriptor",
		colorAttachmentCount = 1,
		colorAttachments     = &color_attachment,
	}

	render_pass := wgpu.CommandEncoderBeginRenderPass(encoder, &render_pass_descriptor)
	defer wgpu.RenderPassEncoderRelease(render_pass)

	wgpu.RenderPassEncoderSetPipeline(render_pass, state.render_pipeline)
	wgpu.RenderPassEncoderDraw(render_pass, 3, 1, 0, 0)
	wgpu.RenderPassEncoderEnd(render_pass)

	cmdbuf := wgpu.CommandEncoderFinish(encoder)
	defer wgpu.CommandBufferRelease(cmdbuf)

	wgpu.QueueSubmit(state.queue, {cmdbuf})
	wgpu.SurfacePresent(state.surface)
}

finish :: proc() {
	wgpu.RenderPipelineRelease(state.render_pipeline)
	wgpu.QueueRelease(state.queue)
	wgpu.DeviceRelease(state.device)
	wgpu.AdapterRelease(state.adapter)
	wgpu.SurfaceRelease(state.surface)

	when ODIN_OS != .JS {
		report := wgpu.GenerateReport(state.instance)
		fmt.printf(
			"Surfaces - allocated: %v, released: %v\n",
			report.surfaces.numAllocated,
			report.surfaces.numReleasedFromUser,
		)
	}

	wgpu.InstanceRelease(state.instance)
}

os_get_surface :: proc(instance: wgpu.Instance) -> (surface: wgpu.Surface) {
	descriptor: wgpu.SurfaceDescriptor
	wayland_src: wgpu.SurfaceSourceWaylandSurface
	x11_src: wgpu.SurfaceSourceXlibWindow

	if glfw.GetPlatform() == glfw.PLATFORM_WAYLAND {
		wayland_src.sType = .SurfaceSourceWaylandSurface
		wayland_src.display = glfw.GetWaylandDisplay()
		wayland_src.surface = glfw.GetWaylandWindow(state.os.window)
		descriptor.nextInChain = &wayland_src
	} else if glfw.GetPlatform() == glfw.PLATFORM_X11 {
		x11_src.sType = .SurfaceSourceXlibWindow
		x11_src.display = glfw.GetX11Display()
		x11_src.window = u64(glfw.GetX11Window(state.os.window))
		descriptor.nextInChain = &x11_src
	} else {
		panic("Unsupported Linux platform")
	}

	return wgpu.InstanceCreateSurface(instance, &descriptor)
}

CLIENT_WIDTH :: 640
CLIENT_HEIGHT :: 480

OS :: struct {
	window:    glfw.WindowHandle,
	minimized: bool,
}

os_init :: proc() {
	ensure(bool(glfw.Init()), "Failed to initialize GLFW")

	glfw.WindowHint_int(glfw.CLIENT_API, glfw.NO_API)

	state.os.window = glfw.CreateWindow(CLIENT_WIDTH, CLIENT_HEIGHT, EXAMPLE_TITLE, nil, nil)
	assert(state.os.window != nil, "Failed to create window")

	glfw.SetFramebufferSizeCallback(state.os.window, size_callback)
	glfw.SetWindowIconifyCallback(state.os.window, minimize_callback)
}

os_run :: proc() {
	dt: f32

	for !glfw.WindowShouldClose(state.os.window) {
		start := time.tick_now()

		glfw.PollEvents()
		if !state.os.minimized {
			frame(dt)
		} else {
			time.sleep(100 * time.Millisecond)
			continue
		}

		dt = f32(time.duration_seconds(time.tick_since(start)))
	}

	finish()

	glfw.DestroyWindow(state.os.window)
	glfw.Terminate()
}

os_get_framebuffer_size :: proc() -> (width, height: u32) {
	iw, ih := glfw.GetFramebufferSize(state.os.window)
	return u32(iw), u32(ih)
}

size_callback :: proc "c" (window: glfw.WindowHandle, width, height: i32) {
	if state.os.minimized do return
	resize()
}

minimize_callback :: proc "c" (window: glfw.WindowHandle, iconified: i32) {
	context = state.ctx
	state.os.minimized = bool(iconified)
}
```
( based on https://github.com/Capati/wgpu-odin/tree/main/examples/triangle )

Which I can't quite get to work (at least not just by using odin run .)

which nets me this error:
```
thread '<unnamed>' (2366104) panicked at src/lib.rs:606:5:
Error in wgpuInstanceCreateSurface: Validation Error

Caused by:
  Failed to create surface for any enabled backend: {}

note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
fatal runtime error: failed to initiate panic, error 5, aborting
Aborted                    (core dumped) odin run .
```
I somehow managed to get this to run using this shell.nix
```nix
{
  pkgs ? import <nixpkgs> { },
}:

pkgs.mkShell {
  buildInputs = with pkgs; [
    glfw
    mesa
    pkg-config
    vulkan-loader
    wayland
  ];

  shellHook = ''
    export LD_LIBRARY_PATH="${pkgs.vulkan-loader}/lib:${pkgs.mesa}/lib''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
    # Testing this again on 2026-06-09 these three lines weren't necessary anymore
    # export VK_ICD_FILENAMES="${pkgs.mesa}/share/vulkan/icd.d/lvp_icd.x86_64.json"
    # export LD_PRELOAD="${pkgs.wayland}/lib/libwayland-client.so"
    # export VK_LAYER_PATH=
  '';
}
```
But I'm not quite sure if this level of setup is normal to be required or if we might need to do something else (like patch the so?)
